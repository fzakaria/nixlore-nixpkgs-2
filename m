From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 23:43:13 +0000
Message-ID: <260751.rc1357562655@nixpkgs.nixlore.dev>
In-Reply-To: <260751.rc1357312429@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev> <260751.rc1357312429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751#discussion_r1357562655
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  hardeningEnable = [ "pie" ];
> +  hardeningEnable = [ "fortify" "stackprotector" "pie" "relro" "bindnow" ];

```sh
$ nix shell "nixpkgs#stdenv.cc.bintools" "nixpkgs#stdenv.cc" "nixpkgs#debian-devscripts" --command hardening-check ./result/bin/ssh
./result/bin/ssh:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes (some protected functions found)
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found!
 ```

after applying this PR

 ```sh
 $ nix shell "nixpkgs#stdenv.cc.bintools" "nixpkgs#stdenv.cc" "nixpkgs#debian-devscripts" --command hardening-check ./result/bin/ssh
./result/bin/ssh:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes (some protected functions found)
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found!
 ```

 stack clash protection should be a false positive https://manpages.debian.org/testing/devscripts/hardening-check.1.en.html
 
> When an executable was built without any character arrays being allocated on the
> stack, this check will lead to false alarms (since there is no use of
> __stack_chk_fail), even though it was compiled with the correct options.


Perhaps your confusion comes from the fact that it's not in the manual that `hardeningEnable` is additive.
