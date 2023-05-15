From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Mon, 15 May 2023 16:55:26 +0000
Message-ID: <218450.rc1194103655@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1194103655
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  # Skip the test_plugin_list_urls as it uses the .git folder, which
> +  # is excluded by default from Nix.
> +  checkPhase = ''
> +    RUST_BACKTRACE=full cargo test --all-features -- \
> +      --skip cli::plugins::ls::tests::test_plugin_list_urls
> +  '';

nit: Ensure tests run in release mode

> To make sure that we don’t compile the sources twice and to actually test the artifacts that will be used at runtime, the tests will be ran in the `release` mode by default.

https://nixos.org/manual/nixpkgs/stable/#running-package-tests

```suggestion
  checkPhase = ''
    RUST_BACKTRACE=full cargo test --release --all-features -- \
      --skip cli::plugins::ls::tests::test_plugin_list_urls
  '';
```

Using the modules arguments would take care of it among other things (like parallelism):

```suggestion
  cargoTestFlags = [ "--all-features" ];
  checkFlags = [ "--skip=cli::plugins::ls::tests::test_plugin_list_urls" ];
```

You can review the check hook here if you'd like: [`master`/pkgs/build-support/rust/hooks/cargo-check-hook.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/hooks/cargo-check-hook.sh)
