From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] sparse: add perl to buildInputs
Date: Wed, 11 Aug 2021 16:31:12 +0000
Message-ID: <133477.c896973601@nixpkgs.nixlore.dev>
In-Reply-To: <133477@nixpkgs.nixlore.dev>
References: <133477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133477#issuecomment-896973601
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133477` at 8ad9b064 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sparse

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/analysis/sparse/default.nix:16:3:
```
   |
16 |   buildInputs = [ libxml2 llvm perl ];
   |   ^
```
