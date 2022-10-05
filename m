From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Wed, 05 Oct 2022 19:59:40 +0000
Message-ID: <194337.rc988301704@nixpkgs.nixlore.dev>
In-Reply-To: <194337.rc987788291@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.rc987788291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r988301704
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

We need `pip` for the Python install step because upstream insists on doing the Python build step as part of their overall CMake build. Moved `python` and `pip` to `nativeBuildInputs`.
