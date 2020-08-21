From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Fri, 21 Aug 2020 06:41:36 +0000
Message-ID: <95656.c678072118@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-678072118
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> generally, `nixos-rebuild` is unaware of a particular users home. This is usually something that is handled by `home-manager` which uses nixos modules but on a per-user level.
> 
> However, you can also use the `runCommand` or another helper (writeScriptBin would probably be best) if don't mind installing the script globally. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix
> 
> ```
>   environment.systemPackages = let
>      my-script = writeScriptBin "my.sh" ''
>         # some script to run
>      '';
>   in [ my-script firefox wget curl ];
> ```
> 
> after doing a `nixos-rebuild`, you should be able to call `my.sh`, as it will be on your PATH

First of all ，Thank you very much。
But I wonder that how to tell nixos-rebuild  “user home”。

> I suspect your script is maybe not copied into the nix store properly, try:
> 
> ```nix
> ''
>   makeWrapper "${yourProgrameLoc + "/bin/${loName}.sh"}" ...
> ''
> ```
> 
> instead. This is just a guess it might be helpful if you could post your full nix expression.
> 
> Maybe a bit more readable:
> 
> ```nix
> let
>   scriptPath = yourProgrameLoc + "/bin/${loName.sh}";
> in ''
>   makeWrapper "${scriptPath}" …
> ''
> ```
> 
> This will make a path _to_ your script and convert it into a derivation and only copy itself into the nix store instead of the whole directory `${yourProgrameLoc}`. I suspect however that its not the issue here.

Thank you very much。
But it doesn‘t work. You can scan the script from "https://prehonor.coding.net/p/nixpkgs/d/nixpkgs/git/tree/master/pkgs/applications/editors/jetbrains/comn.nix"
