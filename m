From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Sun, 06 Nov 2022 01:27:20 +0000
Message-ID: <194337.rc1014754595@nixpkgs.nixlore.dev>
In-Reply-To: <194337.rc987788291@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.rc987788291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r1014754595
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,109 +1,95 @@
> [...]
> +    eigen
> +    glpk
>      python
> +    python.pkgs.absl-py
> +    python.pkgs.matplotlib
> +    python.pkgs.mypy-protobuf
> +    python.pkgs.pandas
> +    python.pkgs.pip

The Nix tooling does not help here. This is not a normal Python package: you can’t `pip install` it from source, only from binary wheels (that don’t work on NixOS). The binary module is built with CMake, not with a standard Python build system. So this is the only reasonably maintainable solution I have.

If you’d like to prove me wrong, feel free to open a separate PR. Meanwhile, can we merge this and at least get the package working again?
