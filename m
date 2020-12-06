From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Sun, 06 Dec 2020 17:58:33 +0000
Message-ID: <106055.rc537091166@nixpkgs.nixlore.dev>
In-Reply-To: <106055.patch.7e0b95eec0b5@nixpkgs.nixlore.dev>
References: <106055@nixpkgs.nixlore.dev> <106055.patch.7e0b95eec0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106055#discussion_r537091166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -268,12 +268,12 @@ in
>  
>    clion = buildClion rec {
>      name = "clion-${version}";
> -    version = "2020.2.5"; /* updated by script */
> +    version = "2020.3"; /* updated by script */

looks like this will need some attention:
```
in/sh" to "/nix/store/r3j288vpmczbl500w6zz89gyfa4nr0b1-bash-4.4-p23/bin/sh"
  checking for references to /build/ in /nix/store/lvn7rxms4ac3drm965684dvglw44bahi-clion-2020.3...
  patchelf: missing filename
  builder for '/nix/store/c9man4kz1wn24nlxa3ajsbjpqm7d7rpx-clion-2020.3.drv' failed with exit code 1
```
```
1 package failed to build:
jetbrains.clion

4 packages built:
jetbrains.goland jetbrains.phpstorm jetbrains.pycharm-community jetbrains.pycharm-professional
```
