From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 08:43:08 +0000
Message-ID: <210866.rc1070965144@nixpkgs.nixlore.dev>
In-Reply-To: <210866.rc1070933937@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.rc1070933937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1070965144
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

On any system using nix, it's essentially guaranteed that bash is already in the nix store. Also, `/bin/sh` is bash on nixos systems. So using dash is adding to the installed size in practice on most systems. Maybe a `.override`able option to allow the user's choice of shell, with a default of bash, would be a decent solution?
