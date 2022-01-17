From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 11:12:03 +0000
Message-ID: <155290.rc785867678@nixpkgs.nixlore.dev>
In-Reply-To: <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r785867678
X-GitHub-Login: pennae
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

these two should ideally be done with a patch to avoid collateral damage, and maybe the next one as well. would also be great if such a patch could be upstreamed so not only nixos benefits from it :)
