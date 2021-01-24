From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.gradient: build fix
Date: Sun, 24 Jan 2021 03:04:17 +0000
Message-ID: <110565.rc563229183@nixpkgs.nixlore.dev>
In-Reply-To: <110565.rc563147756@nixpkgs.nixlore.dev>
References: <110565@nixpkgs.nixlore.dev> <110565.rc563147756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110565#discussion_r563229183
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/log-symbols/default.nix b/pkgs/development/python-modules/log-symbols/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "log-symbols";
> +  version = "0.0.14";
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    # the package is named log-symbols but PyPI files are named log_symbols
> +    pname = "log_symbols";

also, this gets embedded into the url used to fetch the package, so it has to match the pypi listing.
