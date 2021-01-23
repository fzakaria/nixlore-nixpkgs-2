From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.gradient: build fix
Date: Sat, 23 Jan 2021 18:04:36 +0000
Message-ID: <110565.rc563181235@nixpkgs.nixlore.dev>
In-Reply-To: <110565.rc563147756@nixpkgs.nixlore.dev>
References: <110565@nixpkgs.nixlore.dev> <110565.rc563147756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110565#discussion_r563181235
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

this is correct. Some packages were added before PEP 503 was ratified, as long as the attr in python-packages.nix adheres to PEP503, then it's good.
