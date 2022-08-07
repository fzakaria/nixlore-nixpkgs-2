From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/separate-debug-info.sh: don't inhibit strip hook
Date: Sun, 07 Aug 2022 11:35:33 +0000
Message-ID: <185537.rc939652472@nixpkgs.nixlore.dev>
In-Reply-To: <185537.patch.b3b672d5a16a@nixpkgs.nixlore.dev>
References: <185537@nixpkgs.nixlore.dev> <185537.patch.b3b672d5a16a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185537#discussion_r939652472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -102,14 +102,11 @@ stdenv.mkDerivation rec {
> [...]
>      (cd $dev/include && ln -s $(ls -d ${linuxHeaders}/include/* | grep -v "scsi$") .)
>  
> -    # Strip debug out of the static library
> -    $STRIP -S $out/lib/libc.a
>      mkdir -p $out/bin
>  
>  
>      ${if (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32) then

```suggestion
    ${lib.optionalString (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32)
```
