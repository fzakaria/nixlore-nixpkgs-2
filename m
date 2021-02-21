From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-02-14T04-01-33Z -> 2021-02-19T04-38-02Z
Date: Sun, 21 Feb 2021 01:44:17 +0000
Message-ID: <113852.c782779276@nixpkgs.nixlore.dev>
In-Reply-To: <113852@nixpkgs.nixlore.dev>
References: <113852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113852#issuecomment-782779276
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113852` at e85117b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio <https://gist.github.com/c3f8cf2554982c8b3f77bd801d0c2d92>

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
