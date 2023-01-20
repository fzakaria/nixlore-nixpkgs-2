From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: certain components are built (by Google) with CGO enabled and must be patchElf'd
Date: Fri, 20 Jan 2023 01:06:32 +0000
Message-ID: <211689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211689
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build google-cloud-sdk with extra components like so:
  ```
  (google-cloud-sdk.withExtraComponents([
    google-cloud-sdk.components.gke-gcloud-auth-plugin
    google-cloud-sdk.components.config-connector
  ]))
```
2. observe that `ldd $(nix-store -q $(which gcloud))/bin/gke-gcloud-auth-plugin` reports `not a dynamic executable`
3. observe that `ldd $(nix-store -q $(which gcloud))/bin/config-connector` IS a dynamic executable
4. further observe that `nix run nixpkgs#patchelf -- --print-interpreter $(nix-store -q $(which gcloud))/bin/config-connector` reports that the interpreter is `/lib64/ld-linux-x86-64.so.2` which indicates that the binary has not be patched

### Build log
```
N/A
```

### Additional context
There wasn't an obvious way to enable some component patching vs. not patching other things otherwise this'd be more... pull-request-y

### Notify maintainers
@iAmMrinal0 @pradyuman @stephenmw @zimbatm  

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 23.05 (Stoat), 23.05.20230115.6dccdc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(jboyens): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/jboyens/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211689
