From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: fix tests
Date: Sat, 28 Aug 2021 12:56:10 +0000
Message-ID: <135912.rc697866720@nixpkgs.nixlore.dev>
In-Reply-To: <135912.rc697771267@nixpkgs.nixlore.dev>
References: <135912@nixpkgs.nixlore.dev> <135912.rc697771267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135912#discussion_r697866720
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -13,16 +13,24 @@ buildGoModule rec {
> [...]
>      "-X github.com/open-policy-agent/conftest/internal/commands.version=${version}"
>    ];
>  
> +  HOME = "$TMPDIR";
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/conftest --version | grep ${version} > /dev/null

Adding `export HOME=$(mktemp -d)` to installCheckPhase and preCheckPhase fails:

```
> === RUN   TestFind/should_return_Data_Dir_with_cache_if_XDG_DATA_DIRS_is_set.
       >     xdg_test.go:232: unexpected error stat /homeless-shelter: no such file or directory
       > --- FAIL: TestFind (0.00s)
       >     --- PASS: TestFind/should_return_error_if_dir_does_not_exist. (0.00s)
       >     --- FAIL: TestFind/should_return_homeDir_if_no_XDG_path_is_set. (0.00s)
       >     --- FAIL: TestFind/should_return_XDG_DATA_HOME_if_XDG_DATA_HOME_is_set. (0.00s)
       >     --- FAIL: TestFind/should_return_Data_Dir_with_cache_if_XDG_DATA_DIRS_is_set. (0.00s)
       > FAIL
       > FAIL	github.com/open-policy-agent/conftest/plugin	0.010s
       > FAIL
```
Any idea why it fails?

Also tried w/o success:
`export XDG_DATA_HOME=$(mktemp -d)`
`export XDG_DATA_DIRS=$(mktemp -d)`

Tried also at `preCheckPhase` and `installCheckPhase`.

So far adding `HOME = "$TMPDIR";` is what worked.
