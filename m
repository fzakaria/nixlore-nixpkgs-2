From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.{shiboken,pyside}6: init at 6.5.0
Date: Wed, 10 May 2023 11:38:41 +0000
Message-ID: <230986.rc1189779108@nixpkgs.nixlore.dev>
In-Reply-To: <230986.rc1189764817@nixpkgs.nixlore.dev>
References: <230986@nixpkgs.nixlore.dev> <230986.rc1189764817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230986#discussion_r1189779108
X-GitHub-Login: Enzime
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

Just tested it, won't work because inside the archive there's a subdirectory called `pyside-setup-everywhere-src-6.5`
