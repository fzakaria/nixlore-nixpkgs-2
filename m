From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irony-server: fix darwin build
Date: Tue, 15 Jun 2021 00:21:20 +0000
Message-ID: <126893.c861076361@nixpkgs.nixlore.dev>
In-Reply-To: <126893@nixpkgs.nixlore.dev>
References: <126893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126893#issuecomment-861076361
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126893` at ef247a16 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- irony-server

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/irony-server/default.nix:8:3:
```
  |
8 |   buildInputs = [ llvmPackages.libclang llvmPackages.llvm ];
  |   ^
```
