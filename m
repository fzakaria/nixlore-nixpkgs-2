From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-displays: init at 1.5.3
Date: Wed, 15 Jun 2022 00:59:08 +0000
Message-ID: <177582.rc897433617@nixpkgs.nixlore.dev>
In-Reply-To: <177582.patch.281713495f7c@nixpkgs.nixlore.dev>
References: <177582@nixpkgs.nixlore.dev> <177582.patch.281713495f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177582#discussion_r897433617
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/way-displays/default.nix b/pkgs/tools/wayland/way-displays/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  makeFlags = [ "DESTDIR=$(out) PREFIX= PREFIX_ETC="];
> +  postPatch = ''
> +    substituteInPlace src/cfg.cpp --replace "\"/etc" "\"$out/etc"
> +  '';
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ tree pkg-config wayland ];

One element per line.
