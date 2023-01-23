From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-tag-overlay: init at 1.0.0
Date: Mon, 23 Jan 2023 23:09:27 +0000
Message-ID: <205513.rc1084662736@nixpkgs.nixlore.dev>
In-Reply-To: <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
References: <205513@nixpkgs.nixlore.dev> <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205513#discussion_r1084662736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/river-tag-overlay/default.nix b/pkgs/applications/misc/river-tag-overlay/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~leon_plickat";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-hLyXdLi/ldvwPJ1oQQsH5wgflQJuXu6vhYw/qdKAV9E=";
> +  };
> +
> +  buildInputs = [ pixman pkg-config wayland ];

pkg-config goes to nativeBuildInputs otherwise cross compilation will not work.
