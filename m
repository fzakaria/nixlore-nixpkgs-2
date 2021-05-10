From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 23:14:38 +0000
Message-ID: <122472.rc629740920@nixpkgs.nixlore.dev>
In-Reply-To: <122472.patch.9502d50b3ed4@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.patch.9502d50b3ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r629740920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclx/default.nix b/pkgs/development/libraries/tclx/default.nix
> @@ -10,13 +10,11 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ tcl ];
> -
> -  configureFlags = [ "--with-tcl=${tcl}/lib" "--exec-prefix=\${prefix}" ];
> +  # required in order for tclx to properly detect tclx.tcl at runtime
> +  postInstall =
> +    let tclXPkg = "tclx${version}";
> +        tclXLib = "$prefix/lib/${tclXPkg}";
> +     in "ln -s ${tclXLib} ${tclXLib}/${tclXPkg}";

```suggestion
  postInstall = ''
    ln -s $prefix/lib/${tclXPkg} $prefix/lib/tclx${version}/tclx${version}
  '';
```
