From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Sat, 22 Aug 2020 02:00:12 +0000
Message-ID: <95656.c678578760@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-678578760
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I want to know the underlying mechanism of
> > “nixos-rebuild is unaware of a particular users home”.
> 
> Any time you "realize" (build) a derivation, it's done in an isolated build environment. `/home` doesn't exist in this context, so you can't target a script.
> 
> You can however add your script to the store (e.g. `myScript = /home/user/script.sh`) then wrap it later:
> 
> ```
> let
>   myScript = /home/user/script.sh;
> in
> stdenv.mkDerivation {
>   ...
>   makeWrapper ${myScript} $out/bin/script.sh \
>     --prefix ....
> ```
> 
> since "myScript" is a file_path, nix will add it to the store, and then can reference the store path when calling makeWrapper

How does nix  creat the isolated build environment and exclude “/home” ？
