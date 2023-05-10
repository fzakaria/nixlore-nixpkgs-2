From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.{shiboken,pyside}6: init at 6.5.0
Date: Wed, 10 May 2023 11:44:22 +0000
Message-ID: <230986.rc1189784577@nixpkgs.nixlore.dev>
In-Reply-To: <230986.rc1189764817@nixpkgs.nixlore.dev>
References: <230986@nixpkgs.nixlore.dev> <230986.rc1189764817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230986#discussion_r1189784577
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  postPatch = ''
> +    # Don't ignore optional Qt modules
> +    substituteInPlace sources/pyside6/cmake/PySideHelpers.cmake \
> +      --replace \
> +        'string(FIND "''${_module_dir}" "''${_core_abs_dir}" found_basepath)' \
> +        'set (found_basepath 0)'
> +
> +    cd sources/${pname}

So `sourceRoot = "pyside-setup-everywhere-src-${lib.versions.majorMinor version}/sources/${pname}";` should work.
