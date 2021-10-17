From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix pkgsStatic.tinycc (musl)
Date: Sun, 17 Oct 2021 17:27:39 +0000
Message-ID: <141999.rc730449173@nixpkgs.nixlore.dev>
In-Reply-To: <141999.patch.8eeae5320e74@nixpkgs.nixlore.dev>
References: <141999@nixpkgs.nixlore.dev> <141999.patch.8eeae5320e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141999#discussion_r730449173
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -19,12 +19,15 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> -    "--cc=cc"
> +    "--cc=${stdenv.cc.targetPrefix}cc"
> +    "--ar=${stdenv.cc.targetPrefix}ar"

just discovered that this is possible

```suggestion
    "--cc=$CC"
    "--ar=$AR"
```
