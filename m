From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Mon, 15 May 2023 18:09:04 +0000
Message-ID: <218450.rc1194185655@nixpkgs.nixlore.dev>
In-Reply-To: <218450.rc1194103655@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.rc1194103655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1194185655
X-GitHub-Login: konradmalik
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

ahhh, yes, wanted that and learned a thing but...

Some tests started failing on me, and turns out that the release mode was not the cause (as I initially thought) but parallelism. Needed to disable it since some test are accessing the same folder (as far as I understand). So I needed to set this:
```nix
  # some tests access the same folders, don't test in parallel to avoid race conditions
  dontUseCargoParallelTests = true;
```

The commit is amended, please take a look.
