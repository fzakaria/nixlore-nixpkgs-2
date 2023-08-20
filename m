From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-kde: init at unstable-2023-08-15
Date: Sun, 20 Aug 2023 13:38:02 +0000
Message-ID: <247601.rc1299379200@nixpkgs.nixlore.dev>
In-Reply-To: <247601.rc1299318745@nixpkgs.nixlore.dev>
References: <247601@nixpkgs.nixlore.dev> <247601.rc1299318745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247601#discussion_r1299379200
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/doc
> +
> +    name= ./install.sh

`.Xresourses` is installed into `$out/doc`, so that the user can copy it to its home directory if desired. `$out/doc` is not created by the install script. Therefore it should be created explicitly here.

`name ./install.sh` runs the install script. The environment variable `name` (whose value is the package name defined by the nix expression) is set to the empty string. This is needed because the install script uses the environment variable `name` as an indication of the theme name, and we want the default theme name.
