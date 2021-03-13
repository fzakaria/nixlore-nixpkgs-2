From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.1.2 -> 1.1.3
Date: Sat, 13 Mar 2021 15:30:35 +0000
Message-ID: <116206.c798514267@nixpkgs.nixlore.dev>
In-Reply-To: <116206@nixpkgs.nixlore.dev>
References: <116206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116206#issuecomment-798514267
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116206` at 059e370e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- syncthingtray <https://gist.github.com/eb2fd1e79e354ae28577606bd4b3a9db>
- syncthingtray-minimal <https://gist.github.com/8fed484ea0e8a2ec49e1a4016b4a0fa6>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

extra-cmake-modules is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/syncthingtray/default.nix:32:3:
```
   |
32 |   buildInputs = [ qtbase cpp-utilities qtutilities ]
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/syncthingtray/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
