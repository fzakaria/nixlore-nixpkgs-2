From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: add wrapPythonPrograms
Date: Mon, 02 Aug 2021 14:19:19 +0000
Message-ID: <132373.rc681011664@nixpkgs.nixlore.dev>
In-Reply-To: <132373.patch.507d310cdad3@nixpkgs.nixlore.dev>
References: <132373@nixpkgs.nixlore.dev> <132373.patch.507d310cdad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132373#discussion_r681011664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -167,7 +169,10 @@ stdenv.mkDerivation rec {
>  
>      # Samba does its own shebang patching, but uses build Python
>      find "$out/bin" -type f -executable -exec \
> -      sed -i '1 s^#!${python3.pythonForBuild}/bin/python.*^#!${python3.interpreter}^' {} \;
> +      sed -i '1 s^#!${python3Packages.python.pythonForBuild}/bin/python.*^#!${python3Packages.python.interpreter}^' {} \;

```suggestion
      sed -i '1 s^#!${python3.pythonForBuild}/bin/python.*^#!${python3.interpreter}^' {} \;
```
