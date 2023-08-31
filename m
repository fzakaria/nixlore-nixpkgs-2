From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Thu, 31 Aug 2023 14:21:56 +0000
Message-ID: <249654.c1701149632@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1701149632
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it a bit, probably need assistance from someone more familiar than me with building Nix packages. It might be better to also make a module for gpu-screen-recorder in addition to the package updates. All the 'setcap' instances I see in nixpkgs are all in modules, which makes sense.

It'd probably be something like this:

``` nix
programs = {
    gpu-screen-recorder = { 
      enable = true;
      enableService = true; # Default false. Will need to be modified because of 'pactl' commands.
      enableGtkFrontend = true; # Default true
      enableDisplayCapture = true; # Default true, runs setcap commands. Might need a better name.
    };
};
```

For non-NixOS users that use nix, they'd only be able to install the packages which would not automatically do these changes, at least the setcap ones.

Regarding CUDA, I tried just removing the CUDA dependencies and it throws up at me before it even starts compiling, which I don't quite understand yet.

```
❯ nix-build -A gpu-screen-recorder
error:
       … while evaluating a branch condition

         at /home/keenan/Downloads/nixpkgs/lib/customisation.nix:86:7:

           85|     in
           86|       if builtins.isAttrs result then
             |       ^
           87|         result // {

       … while calling the 'isAttrs' builtin

         at /home/keenan/Downloads/nixpkgs/lib/customisation.nix:86:10:

           85|     in
           86|       if builtins.isAttrs result then
             |          ^
           87|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'cudatoolkit'

       at /home/keenan/Downloads/nixpkgs/pkgs/applications/video/gpu-screen-recorder/default.nix:1:1:

            1| { stdenv
             | ^
            2| , lib
```
