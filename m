From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 10:28:00 +0000
Message-ID: <155290.rc785827037@nixpkgs.nixlore.dev>
In-Reply-To: <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r785827037
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # fix test_rename_config
> +    # TODO remove after next version
> +    substituteInPlace tests/testcases/test_migrations.py \
> +      --replace 'os.rmdir(new)' 'import shutil;shutil.rmtree(new)'
> +
> +    # use build dir not /tmp
> +    ${findutils}/bin/find tests -iname '*.py' | while read file; do substituteInPlace "$file" --replace '"/tmp' '"/build/tmp'; done
> +  '' + (if xmodmap == null then "" else ''

another stylistic nit:
```suggestion
  '' + (lib.optionalString (xmodmap != null) ''
```
