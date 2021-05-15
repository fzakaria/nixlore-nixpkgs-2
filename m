From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sat, 15 May 2021 08:18:51 +0000
Message-ID: <122322.rc632914815@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc632840647@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc632840647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632914815
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,57 @@
> [...]
> +    substituteInPlace doc/Makefile \
> +      --replace ginstall-info install-info
> +
> +    substituteInPlace Config \
> +      --replace '/usr/local' "$out" \
> +      --replace '$(SHARE_DIR)/man' "$doc/share/man" \
> +      --replace '$(SHARE_DIR)/doc' "$doc/share/doc" \
> +      --replace '$(SHARE_DIR)/info' "$doc/share/info" \

Done
