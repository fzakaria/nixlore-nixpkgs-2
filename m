From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: add optional nvml support
Date: Sun, 03 Jan 2021 09:44:43 +0000
Message-ID: <107030.c753591854@nixpkgs.nixlore.dev>
In-Reply-To: <107030@nixpkgs.nixlore.dev>
References: <107030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107030#issuecomment-753591854
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm running `nixpkgs-review` on my local commits for a different package that I want to send as a PR and it seems that this pull request breaks things:
```
error: --- TypeError ---------------------------------------------------------------------------------------------------------------------------------- nix-env
at: (69:16) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

    68|     let
    69|       result = f origArgs;
      |                ^
    70| 

anonymous function at /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/pkgs/applications/networking/cluster/nomad/generic.nix:1:1 called without required argument 'nvidiaGpuSupport'
------------------------------------------------------------------------- show-trace --------------------------------------------------------------------------
trace: while evaluating 'makeOverridable'
at: (67:24) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

    66|   */
    67|   makeOverridable = f: origArgs:
      |                        ^
    68|     let

trace: from call site
at: (121:8) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

   120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
   121|     in makeOverridable f (auto // args);
      |        ^
   122| 

trace: while evaluating 'callPackageWith'
at: (117:35) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

   116|   */
   117|   callPackageWith = autoArgs: fn: args:
      |                                   ^
   118|     let

trace: from call site
at: (3:1) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/pkgs/applications/networking/cluster/nomad/1.0.nix

     2| 
     3| callPackage ./generic.nix {
      | ^
     4|   inherit buildGoPackage;

trace: while evaluating anonymous lambda
at: (1:1) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/pkgs/applications/networking/cluster/nomad/1.0.nix

     1| { callPackage, buildGoPackage }:
      | ^
     2| 

trace: from call site
at: (69:16) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

    68|     let
    69|       result = f origArgs;
      |                ^
    70| 

trace: while evaluating 'makeOverridable'
at: (67:24) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

    66|   */
    67|   makeOverridable = f: origArgs:
      |                        ^
    68|     let

trace: from call site
at: (121:8) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

   120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
   121|     in makeOverridable f (auto // args);
      |        ^
   122| 

trace: while evaluating 'callPackageWith'
at: (117:35) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/lib/customisation.nix

   116|   */
   117|   callPackageWith = autoArgs: fn: args:
      |                                   ^
   118|     let

trace: from call site
at: (6140:15) in file: /home/wsh/.cache/nixpkgs-review/rev-27bc58d295719966402a820fdd8f2b2a54bb5b90/nixpkgs/pkgs/top-level/all-packages.nix

  6139|   };
  6140|   nomad_1_0 = callPackage ../applications/networking/cluster/nomad/1.0.nix {
      |               ^
  6141|     buildGoPackage = buildGo115Package;

```
