From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: init at 2.9.0
Date: Tue, 20 Jul 2021 19:32:45 +0000
Message-ID: <130774.c883642015@nixpkgs.nixlore.dev>
In-Reply-To: <130774@nixpkgs.nixlore.dev>
References: <130774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130774#issuecomment-883642015
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130774` at 9ade6773 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- github-desktop

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/github-desktop/default.nix:34:3:
```
   |
34 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/github-desktop/default.nix:56:3:
```
   |
56 |   installPhase = ''
   |   ^
```
