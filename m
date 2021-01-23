From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.gradient: build fix
Date: Sat, 23 Jan 2021 12:35:13 +0000
Message-ID: <110565.rc563147756@nixpkgs.nixlore.dev>
In-Reply-To: <110565.patch.dc002149741d@nixpkgs.nixlore.dev>
References: <110565@nixpkgs.nixlore.dev> <110565.patch.dc002149741d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110565#discussion_r563147756
X-GitHub-Login: SuperSandro2000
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

I think the pname should be with _ but in top level python it should be with -. @jonringer
