From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Thu, 17 Jun 2021 02:03:49 +0000
Message-ID: <123318.rc653171867@nixpkgs.nixlore.dev>
In-Reply-To: <123318.patch.23ef99ff8f76@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev> <123318.patch.23ef99ff8f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#discussion_r653171867
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch b/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
> @@ -0,0 +1,41 @@
> [...]
> ++def where():
> ++    nix_ssl_cert_file = os.getenv("NIX_SSL_CERT_FILE")
> ++    if nix_ssl_cert_file and os.path.exists(nix_ssl_cert_file):
> ++        return nix_ssl_cert_file
> ++
> ++    NIXOS_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt"
> ++    if os.path.exists(NIXOS_CA_BUNDLE):
> ++        return NIXOS_CA_BUNDLE

```suggestion
+    nixos_ca_bundle = "/etc/ssl/certs/ca-certificates.crt"
+    if os.path.exists(nixos_ca_bundle):
+        return nixos_ca_bundle
```

Lowercasing them is fine, since they're local variables.
