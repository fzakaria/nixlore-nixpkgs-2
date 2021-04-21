From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: 3.5.2 -> 3.5.5
Date: Wed, 21 Apr 2021 03:45:44 +0000
Message-ID: <120021.c823755461@nixpkgs.nixlore.dev>
In-Reply-To: <120021@nixpkgs.nixlore.dev>
References: <120021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120021#issuecomment-823755461
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120021` at 158f03a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- polybar
- polybarFull

--------

Result of `nixpkgs-review pr 120021` at 158f03a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- polybar
- polybarFull

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/polybar/default.nix:46:5:
```
   |
46 |     buildInputs = [
   |     ^
```
