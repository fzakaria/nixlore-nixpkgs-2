From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Tue, 18 Aug 2020 00:51:49 +0000
Message-ID: <95656.c675187442@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-675187442
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use a local file as an input to a derivation. It will then be converted into a derivation itself and copied to `/nix/store`.
> 
> Just make sure `yourProgrameLoc` points to a valid path and `webstorm.sh` can be executed which `makeWrapper` complains about.
> 
> You also might not want to edit nix expressions in nixpkgs: It works just fine, but it's annoying to maintain and update what is effectively your own fork of it then: For every upstream update you have to make sure your change is still good. You could use an [overlay](https://nixos.org/nixpkgs/manual/#chap-overlays) and override the `postInstall` hook to achieve what you want for example.

I am confirm that “/ah/prehonor/Programmers/WebStorm/bin/webstorm.sh” is an executable file，but it still says the error “it is not an executable file” when I execute “nixos-rebuild switch   -I nixpkgs=/home/prehonor/Public/Code/nixpkgs”。I dont know why it is。 So, I custom mymakewrapper.sh  that is copy of "/home/prehonor/Public/Code/nixpkgs/pkgs/build-support/setup-hooks/make-wapper.sh" with comment on line ' "assertExecutable "$prog" ' in the function "wrapProgram" called by "makeWrapper".
