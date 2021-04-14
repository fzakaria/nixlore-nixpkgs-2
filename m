From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Wed, 14 Apr 2021 20:42:48 +0000
Message-ID: <119456.c819818709@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#issuecomment-819818709
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119456` at dd299588 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- dotnet-sdk_5 (dotnetCorePackages.sdk_5_0)
- fsharp41
- msbuild
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- roslyn
- ryujinx

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/games/osu-lazer/default.nix:103:3:
```
    |
103 |   fixupPhase = ''
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/osu-lazer/default.nix:28:15:
```
   |
28 |   patches = [ ./bypass-tamper-detection.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `alsaPlugins`.
Near pkgs/games/osu-lazer/default.nix:3:48:
```
  |
3 | , ffmpeg_4, alsaLib, SDL2, lttng-ust, numactl, alsaPlugins
  |                                                ^
```
--------

Result of `nixpkgs-review pr 119456` at dd299588 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- fsharp41 <https://gist.github.com/d73b2548a7622694db54ed5a4fe83ae1>
- msbuild <https://gist.github.com/f86c909e6796f8f1a942406b0dfc0f63>
- omnisharp-roslyn <https://gist.github.com/b72afcdcece49480357632a6aac4d55a>
- roslyn <https://gist.github.com/00ab339354fe1ccb873645790745bed3>

  2 packages built successfully:

- dotnet-sdk_5 (dotnetCorePackages.sdk_5_0)
- opentabletdriver

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
