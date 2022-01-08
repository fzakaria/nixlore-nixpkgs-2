From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 08:16:34 +0000
Message-ID: <153665.rc780645652@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780645652
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,48 +1,55 @@
> [...]
>      export sourceRoot=prl-tools-build
> -    7z x "Parallels Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso" -o$sourceRoot
> +    7z x "Parallels Desktop.app/Contents/Resources/Tools/prl-tools-lin${if aarch64 then "-arm" else ""}.iso" -o$sourceRoot
>      if test -z "$libsOnly"; then
>        ( cd $sourceRoot/kmods; tar -xaf prl_mod.tar.gz )
>      fi
> -    ( cd $sourceRoot/tools; tar -xaf prltools${if x64 then ".x64" else ""}.tar.gz )
> +    # TODO

What remains to be done here? Also I guess we want to drop the comment below -- it's not relevant anymore, or is it?
