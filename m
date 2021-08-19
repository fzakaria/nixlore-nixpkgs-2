From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparse: 0.5.0 -> 0.6.3 and fixes
Date: Thu, 19 Aug 2021 04:18:56 +0000
Message-ID: <134638.c901597122@nixpkgs.nixlore.dev>
In-Reply-To: <134638@nixpkgs.nixlore.dev>
References: <134638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134638#issuecomment-901597122
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134638` at ae7645de run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sparse

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/analysis/sparse/default.nix:21:3:
```
   |
21 |   buildInputs = [ gtk3 libxml2 llvm perl sqlite ];
   |   ^
```
