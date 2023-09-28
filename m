From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 06:25:58 +0000
Message-ID: <254813.rc1339591920@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337554450@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337554450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1339591920
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,79 +1,46 @@
> [...]
> -  # new threads (which is used by `cargo test`) to be _big enough_
> -  RUST_MIN_STACK = 8 * 1024 * 1024; # 8 MiB
> +  # liboqs requires quite a lot of stack memory, thus we adjust
> +  # Increase the default stack size picked for new threads (which is used
> +  # by `cargo test`) to be _big enough_.
> +  # Only set this value for the check phase (not as an environment variable for the derivation),
> +  # because it is only required in this phase.
> +  preCheck = "export RUST_MIN_STACK=${builtins.toString (8 * 1024 * 1024)}"; # 8 MiB

Wasn't it like that only the indented string is concatenated when merging attribute sets, while the single line string literal is overwritten?
