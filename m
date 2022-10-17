From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes/apiserver: Aggregation layer not supported with EasyCerts PKI
Date: Mon, 17 Oct 2022 22:57:20 +0000
Message-ID: <196486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196486
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the `services.kubernetes` module and its _easyCerts_ option, the _apiserver_ is initialised with a set of certificates bound against a single Root CA. In this process, the certificate (and corresponding key) `kube-apiserver-proxy-client` are generated and signed against this CA, and supplied to_apiserver_ using the commands `---proxy-client-cert-file` and `--proxy-client-key-file`. However, if usage of the Aggregation Layer (which allows extension in-cluster API servers) is desired, the option `--requestheader-client-ca-file` must also be supplied, which defines the signing CA to validate requestheader requests.

Because the only signing CA available is the root one, if one were to set `--requestheader-client-ca-file` to the root CA, pretty much every request to _apiserver_ would fail, as all requests would be treated as `requestheader` requests (and be invalidated). **See https://kubernetes.io/docs/tasks/extend-kubernetes/configure-aggregation-layer/#ca-reusage-and-conflicts for a description of this behaviour.**

In effect, I'm saying that https://github.com/NixOS/nixpkgs/commit/2e29412e9c33ebc2d78431dfc14ee2db722bcb30 (PR https://github.com/NixOS/nixpkgs/pull/57693) was not properly implemented by virtue of being improperly pinned to the primary CA certificate.


The upstream CA documentation explicitely calls for separate CAs for the control plane, etcd, and front-proxy: https://kubernetes.io/docs/setup/best-practices/certificates/#single-root-ca

Further details on setting up the aggregation layer are here: https://kubernetes.io/docs/tasks/extend-kubernetes/configure-aggregation-layer/

The presence of this bug blocks setting up extension API servers, including the metrics server, which is an integral part of the Kubernetes scaling mechanisms.

### Proposed Solution
I would propose slightly re-engineering the EasyCerts solution to either sign the front-proxy as a separate CA, or sign it as an intermediate (which can then be supplied to _apiserver_ with the `--requestheader-client-ca-file` option).

Ideally, we would adopt the upstream CA documentation's suggestion of using a separate CA for the `etcd` certificates, but this may break backwards compatibility with existing clusters (?).

Further, adding these options to the _apiserver_ by default would not break any existing installation, but would allow people to get going with things like `metrics-server` without any additional setup on the control plane side.

### Notify maintainers
@johanot @fpletz (as authors of module refactor), @markus2342 (as author of https://github.com/NixOS/nixpkgs/commit/2e29412e9c33ebc2d78431dfc14ee2db722bcb30), @globin (as approver of https://github.com/NixOS/nixpkgs/pull/57693)

### Metadata
(semi-irrelevant, but for the sake of it)

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.3501.2eca8b63499`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196486
