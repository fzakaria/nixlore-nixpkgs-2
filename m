From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.10 -> 4.0.1
Date: Fri, 27 May 2022 17:25:07 +0000
Message-ID: <174842.rc883806452@nixpkgs.nixlore.dev>
In-Reply-To: <174842.rc883780167@nixpkgs.nixlore.dev>
References: <174842@nixpkgs.nixlore.dev> <174842.rc883780167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174842#discussion_r883806452
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,17 +1,24 @@
> -{ lib, stdenv, fetchFromGitHub, darwin, xxd }:
> +{ lib, stdenv, fetchFromGitHub, runCommand, darwin, xxd }:
>  
> +let
> +  buildSymlinks = runCommand "yabai-build-symlinks" { } ''
> +    mkdir -p $out/bin
> +    ln -s /usr/bin/xcrun /usr/bin/xcodebuild /usr/bin/tiffutil /usr/bin/qlmanage $out/bin

I didn't know about the sandbox concept.

The [`macvim`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/macvim.nix) package also uses a very similar configuration to yabai. Would it be ok if I apply the `sandboxProfile` like the one below?

```nix
{
  sandboxProfile = ''
    (allow file-read* file-write* process-exec mach-lookup)
    ; block homebrew dependencies
    (deny file-read* file-write* process-exec mach-lookup (subpath "/usr/local") (with no-log))
  '';
}
```
