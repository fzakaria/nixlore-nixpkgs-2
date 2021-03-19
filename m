From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.46.916.g416cacf1 -> 1.1.55.494.gca75f788
Date: Fri, 19 Mar 2021 00:35:22 +0000
Message-ID: <116805.c802415468@nixpkgs.nixlore.dev>
In-Reply-To: <116805@nixpkgs.nixlore.dev>
References: <116805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116805#issuecomment-802415468
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116805` at de7418b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spotify
- spotify-unwrapped <https://gist.github.com/ea85d57ba1f2fb6e9169b9acd703ae41>
- spotifywm <https://gist.github.com/b0955baf6f1de04ca621954b5651ddc6>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

squashfsTools is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/spotify/default.nix:85:3:
```
   |
85 |   buildInputs = [ squashfsTools ];
   |   ^
```
