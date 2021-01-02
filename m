From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: 0.1.6 -> 0.1.7, fix python module
Date: Sat, 02 Jan 2021 23:02:21 +0000
Message-ID: <108259.rc550930660@nixpkgs.nixlore.dev>
In-Reply-To: <108259.patch.f3074391a113@nixpkgs.nixlore.dev>
References: <108259@nixpkgs.nixlore.dev> <108259.patch.f3074391a113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108259#discussion_r550930660
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
> @@ -18,6 +18,10 @@ buildPythonPackage rec {
>  
>    buildInputs = [ nix boost ];
>  
> +  postInstall = ''
> +    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH python -c "import nix"

Afaik the same as: 

```
pythonImportsCheck = [ "nix" ];
```
