From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.5 > 1.10.6
Date: Mon, 10 May 2021 14:09:54 +0000
Message-ID: <122445.c836748381@nixpkgs.nixlore.dev>
In-Reply-To: <122445@nixpkgs.nixlore.dev>
References: <122445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122445#issuecomment-836748381
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122445` at 3558b122 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- freeswitch

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/sip/freeswitch/default.nix:1:20:
```
  |
1 | { fetchFromGitHub, fetchpatch, stdenv, lib, pkg-config, autoreconfHook
  |                    ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/sip/freeswitch/default.nix:114:3:
```
    |
114 |   buildInputs = [
    |   ^
```
