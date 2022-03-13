From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sun, 13 Mar 2022 21:09:19 +0000
Message-ID: <153542.c1066182534@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1066182534
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you know what... I think this could be bc `addOpenGLRunpath` ([source](https://github.com/NixOS/nixpkgs/blob/7a9ee0a0efeb4e28a8cfc58a65c3266260177ac1/pkgs/build-support/add-opengl-runpath/setup-hook.sh#L8)) adds `/run/opengl-driver(-32)/lib` to runpath, but some binaries are looking for cudatoolkit .so files which live in cudatoolkit. For example, we had to add cudatoolkit-specific things to runpath in jaxlib-bin:
https://github.com/NixOS/nixpkgs/blob/ad826d3b93b9f2d069beeb3c259d192146309ec3/pkgs/development/python-modules/jaxlib/bin.nix#L116-L119

You should be able to run with `LD_DEBUG=all` to figure out which .so files it's looking for, then find where those live in cudatoolkit by inspecting the appropriate /nix/store directory. That should tell you exactly what needs to be added with patchelf.
