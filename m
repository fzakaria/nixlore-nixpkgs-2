From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherape: 0.9.19 -> 0.9.20
Date: Tue, 18 May 2021 11:20:17 +0000
Message-ID: <123492.c843084388@nixpkgs.nixlore.dev>
In-Reply-To: <123492@nixpkgs.nixlore.dev>
References: <123492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123492#issuecomment-843084388
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123492` at f96f1a03 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- etherape
- tests.trivial

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/sniffers/etherape/default.nix:12:3:
```
   |
12 |   buildInputs = [
   |   ^
```
