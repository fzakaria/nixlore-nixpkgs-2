From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 16:24:00 +0000
Message-ID: <155290.rc786151952@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785867678@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785867678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786151952
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # fix exit code for test script
> +    substituteInPlace tests/test.py \
> +      --replace 'unittest.TextTestRunner(verbosity=2).run(testsuite)' 'sys.exit(not unittest.TextTestRunner(verbosity=2).run(testsuite).wasSuccessful())'
> +
> +    # fix test_rename_config
> +    # TODO remove after next version
> +    substituteInPlace tests/testcases/test_migrations.py \
> +      --replace 'os.rmdir(new)' 'import shutil;shutil.rmtree(new)'

It's upstream already but in a large commit and there isn't a new upstream release yet.

https://github.com/sezanzeb/input-remapper/commit/47bcefa7f382abc4c7b00cc9876262406c1615d2#diff-8bf02d9f9d1d918900aae47ea75ecd7d1330e2b0a34738b710be164dfbd31d3bL65
