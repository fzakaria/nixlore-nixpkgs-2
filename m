From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: init at 0.9.10
Date: Thu, 10 Mar 2022 17:33:24 +0000
Message-ID: <163483.rc823978790@nixpkgs.nixlore.dev>
In-Reply-To: <163483.rc823698624@nixpkgs.nixlore.dev>
References: <163483@nixpkgs.nixlore.dev> <163483.rc823698624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163483#discussion_r823978790
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoSha256 = "0c0i274dkz3jx9dzcxl9hyf3imiga8vb6m6jc5z1f1wdq3vknh9r";
> +
> +  cargoTestFlags = [ # TODO: investigate some more why these tests fail in nix
> +    "--"
> +    "--skip" "tests_integration::test_relocated_run"
> +    "--skip" "tests_integration::test_run"
> +    "--skip" "tests_integration::test_run_after_build"
> +  ];

I've never seen that `--skip::test_name` syntax before for cargo test... applying this change gives:

```
builder for '/nix/store/ri79ib018dyqwfyng05nj82zfj8q815s-cargo-nextest-0.9.10.drv' failed with exit code 1; last 10 log lines:
     Compiling chrono v0.4.19
     Compiling quick-junit v0.1.5 (/build/source/quick-junit)
     Compiling nextest-runner v0.4.0 (/build/source/nextest-runner)
     Compiling cargo-nextest v0.9.10 (/build/source/cargo-nextest)
     Compiling proptest-derive v0.3.0
      Finished release [optimized] target(s) in 16.55s
       Running unittests (target/x86_64-unknown-linux-gnu/release/deps/cargo_nextest-447e7ff36364e34f)
  error: Unrecognized option: 'skip::tests_integration::test_relocated_run'
  error: test failed, to rerun pass '-p cargo-nextest --lib'
  builder for '/nix/store/ri79ib018dyqwfyng05nj82zfj8q815s-cargo-nextest-0.9.10.drv' failed with exit code 101
```
