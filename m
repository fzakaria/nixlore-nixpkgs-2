From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 18:23:42 +0000
Message-ID: <155290.rc786227406@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785849921@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785849921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786227406
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    ${findutils}/bin/find tests -iname '*.py' | while read file; do substituteInPlace "$file" --replace '"/tmp' '"/build/tmp'; done
> +  '' + (if xmodmap == null then "" else ''
> +    # fix paths for xmodmap
> +    substituteInPlace tests/test.py \
> +      --replace '"xmodmap"' '"${xmodmap}/bin/xmodmap"'
> +    substituteInPlace inputremapper/system_mapping.py \
> +      --replace '["xmodmap", "-pke"]' '["${xmodmap}/bin/xmodmap", "-pke"]' \
> +      --replace '"Optional `xmodmap` command not found. This is not critical."' '"Optional `xmodmap` command not found. This is not critical.", exc_info=True'

Done
