From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bochs: 2.6.11 -> 2.7
Date: Fri, 06 Aug 2021 07:30:50 +0000
Message-ID: <132848.c894064852@nixpkgs.nixlore.dev>
In-Reply-To: <132848@nixpkgs.nixlore.dev>
References: <132848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132848#issuecomment-894064852
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132848` at cf51f4af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bochs

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/bochs/default.nix:35:3:
```
   |
35 |   buildInputs = [
   |   ^
```
