From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Thu, 17 Jun 2021 02:54:30 +0000
Message-ID: <123318.rc653188215@nixpkgs.nixlore.dev>
In-Reply-To: <123318.rc653171867@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev> <123318.rc653171867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#discussion_r653188215
X-GitHub-Login: jonringer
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

Constants would be declared at the top, usually after imports.

This is just inside the `where()` function, and used as variables. So I think @mweinelt 's suggestion is appropriate.
