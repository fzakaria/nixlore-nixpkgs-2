From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: init at 25.5.1
Date: Mon, 07 Feb 2022 10:35:05 +0000
Message-ID: <157921.rc800519199@nixpkgs.nixlore.dev>
In-Reply-To: <157921.rc800251514@nixpkgs.nixlore.dev>
References: <157921@nixpkgs.nixlore.dev> <157921.rc800251514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157921#discussion_r800519199
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch-setup/default.nix b/pkgs/games/itch-setup/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-bcJKqhgZK42Irx12BIvbTDMb/DHEOEXljetlDokF7x8=";
> +    executable = true;
> +  };
> +
> +in
> +(writeShellScriptBin pname ''exec ${steam-run}/bin/steam-run ${src} "$@"'') // {
> +
> +  passthru = { inherit pname version src; };

https://github.com/NixOS/nixpkgs/blob/93e7e038c35a14f6afa36e768d9fac2afe572c45/pkgs/build-support/trivial-builders.nix#L116

The attribute is called `name`, not `pname` and neither`src` nor `version` arepassed by default.
