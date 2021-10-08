From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: fix cross-compile
Date: Fri, 08 Oct 2021 23:47:57 +0000
Message-ID: <141028.rc725395144@nixpkgs.nixlore.dev>
In-Reply-To: <141028.patch.2fd8d5786d79@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev> <141028.patch.2fd8d5786d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028#discussion_r725395144
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,11 +1,16 @@
> [...]
> +  nativeBuildInputs = [ perl ];
>    buildInputs = [ perl ];
> -  preConfigure = "patchShebangs .";
> +  configurePhase = ''
> +    patchShebangs --build configure
> +    ./configure --prefix=$out --shell=${runtimeShell} --yes
> +  '';
> +  buildPhase = "patchShebangs --host .";

I arrived at something slightly different:

```suggestion
  preConfigure = ''
    patchShebangs --build configure
    patchShebangs --host .
  '';
  configurePlatforms = [];
```
and add bash to buildInputs instead of using runtimeShell

Also, you may want to set `strictDeps = true`
