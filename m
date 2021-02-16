From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-02-11T08-23-43Z -> 2021-02-14T04-01-33Z
Date: Tue, 16 Feb 2021 09:22:29 +0000
Message-ID: <113279.c779700797@nixpkgs.nixlore.dev>
In-Reply-To: <113279@nixpkgs.nixlore.dev>
References: <113279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113279#issuecomment-779700797
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113279` at b1eca3e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio <https://gist.github.com/e39886a9ec174875af1d76e685f1f046>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/minio/default.nix:30:3:
```
   |
30 |   buildFlagsArray = [
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
