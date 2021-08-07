From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mit-scheme: 10.1.10 -> 11.2
Date: Sat, 07 Aug 2021 17:33:22 +0000
Message-ID: <133017.rc684658515@nixpkgs.nixlore.dev>
In-Reply-To: <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
References: <133017@nixpkgs.nixlore.dev> <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133017#discussion_r684658515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
> @@ -1,12 +1,13 @@
> [...]
> -  bootstrapFromC = ! (stdenv.isi686 || stdenv.isx86_64);
> +  version = "11.2";
> +  bootstrapFromC = ! ((stdenv.isLinux && stdenv.isAarch64) || stdenv.isx86_64);
>  
> -  arch = if      stdenv.isi686   then "-i386"
> -         else                         "-x86-64";
> +  arch = if stdenv.isLinux && stdenv.isAarch64 then "-aarch64le"
> +         else                                       "-x86-64";

```suggestion
  arch = if stdenv.isLinux && stdenv.isAarch64 then
    "-aarch64le"
   else
     "-x86-64";
```
