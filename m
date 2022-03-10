From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: init at 0.9.10
Date: Thu, 10 Mar 2022 13:08:05 +0000
Message-ID: <163483.rc823698624@nixpkgs.nixlore.dev>
In-Reply-To: <163483.patch.c1b3f44c6aeb@nixpkgs.nixlore.dev>
References: <163483@nixpkgs.nixlore.dev> <163483.patch.c1b3f44c6aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163483#discussion_r823698624
X-GitHub-Login: SuperSandro2000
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

```suggestion
  checkFlags = [
     # TODO: investigate some more why these tests fail in nix
    "--skip=tests_integration::test_relocated_run"
    "--skip=tests_integration::test_run"
    "--skip=tests_integration::test_run_after_build"
  ];
```
normally I would expect it to look like this
