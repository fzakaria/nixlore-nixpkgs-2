From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 10:01:16 +0000
Message-ID: <210866.rc1071045840@nixpkgs.nixlore.dev>
In-Reply-To: <210866.rc1070933937@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.rc1070933937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1071045840
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    url = "http://software.kimmo.suominen.com/${pname}-${version}.tar.gz";
> +    sha256 = "039a140fa11cf153cc4d03e4f753b7ff142cab88ff116b7600ccf9edee81927c";
> +  };
> +
> +  makeFlags = [
> +    "TOOLPATH=${coreutils}/bin:${gnused}/bin:${less}/bin"
> +    "PREFIX=${placeholder "out"}"
> +    "SHELL=${dash}/bin/dash"

You can't tie to a nixos option in a package, I'm afraid. Other than by referencing `/bin/sh` directly, anyway, but depending on well-known paths is discouraged when packaging for nix. `/bin/sh` only exists on nixos systems as a compromise.

If there was a global way to configure this, it would be through nixpkgs config, but there doesn't seem to be an accepted option for it there. This kind of "use flag-like" config seems to have fallen out of favor, and was never well standardized, anyway.
