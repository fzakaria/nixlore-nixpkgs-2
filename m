From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 14 Apr 2022 06:13:15 +0000
Message-ID: <168413.rc850114170@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc850095953@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc850095953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r850114170
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -409,7 +409,7 @@ in
>          # Simple executable tools
>          concatMap (p: [ (getBin p) (getLib p) ]) [
>              gzip bzip2 xz bash binutils.bintools coreutils diffutils findutils
> -            gawk gnumake gnused gnutar gnugrep gnupatch patchelf ed
> +            gawk gnumake gnused gnutar gnugrep gnupatch patchelf ed file

Ah, no I did not.  Thank you for reminding me!

```
$ git log --oneline | head -n 2
dbdca8de867 libidn2: facilitate its self-autoreconf-ing behavior
0bec8faa22d fixLibtool(): patch ./configure, add `file` to common-path.nix
$ nix-store -q --requisites $(nix-build $(nix-instantiate . -A stdenv)) | grep bootstrap-tools
$
```

So, it looks like we're good.

Is there a reason why `pkgs/stdenv/linux/default.nix` doesn't use `disallowedRequisites` to make this check automatic?  For example, like #168590.  I suppose @Ericson2314 could answer this.
