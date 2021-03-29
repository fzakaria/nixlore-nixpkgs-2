From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: enable parallel building
Date: Mon, 29 Mar 2021 20:37:20 +0000
Message-ID: <117958.c809696436@nixpkgs.nixlore.dev>
In-Reply-To: <117958@nixpkgs.nixlore.dev>
References: <117958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117958#issuecomment-809696436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117958` at 6d4741ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- byobu
- germinal
- overmind
- tmux
- tmux-cssh

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/tmux/default.nix:41:3:
```
   |
41 |   buildInputs = [
   |   ^
```
