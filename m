From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazel 3 add fish completions
Date: Mon, 13 Jul 2020 12:58:25 +0000
Message-ID: <93062.rc453630093@nixpkgs.nixlore.dev>
In-Reply-To: <93062.patch.06b3844573dd@nixpkgs.nixlore.dev>
References: <93062@nixpkgs.nixlore.dev> <93062.patch.06b3844573dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93062#discussion_r453630093
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -507,9 +507,15 @@ stdenv.mkDerivation rec {
> [...]
>      # shell completion files
> -    mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions
> -    mv ./bazel_src/output/bazel-complete.bash $out/share/bash-completion/completions/bazel
> -    cp ./bazel_src/scripts/zsh_completion/_bazel $out/share/zsh/site-functions/
> +    install -Dm644 \
> +      ./bazel_src/output/bazel-complete.bash \
> +      $out/share/bash-completion/completions/bazel/bazel-complete.bash
> +    install -Dm755 \

This can be 644 as well.
