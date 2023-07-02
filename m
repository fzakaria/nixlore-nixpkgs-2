From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-toml-lint: init at 0.1.1
Date: Sun, 02 Jul 2023 08:07:02 +0000
Message-ID: <241009.rc1249339662@nixpkgs.nixlore.dev>
In-Reply-To: <241009.rc1249280789@nixpkgs.nixlore.dev>
References: <241009@nixpkgs.nixlore.dev> <241009.rc1249280789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241009#discussion_r1249339662
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-toml-lint/default.nix b/pkgs/development/tools/rust/cargo-toml-lint/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-ujdekIucqes2Wya4jwTMLstb8JMptbAlqYhgMxfp2gg=";
> +
> +  meta = with lib; {
> +    description = "A simple linter for Cargo.toml manifests";
> +    homepage = "https://github.com/fuellabs/cargo-toml-lint";
> +    license = with licenses;[ mit asl20 ];

I guess my hesitation here is that fwiu these meta fields are more aimed at aiding tooling (like nix-env, the repl, etc), and I'm not sure we should add to the existing PR churn for something like this, particularly when many existing pkgs don't do this.

I appreciate the desire to reduce ambiguity though! I wonder if at some point we can make this more explicit with something like `license = licenses.choiceOf [ asl20 mit  ];` and some more sophisticated `license` field spec in the future.
