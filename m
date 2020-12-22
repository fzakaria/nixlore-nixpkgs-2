From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 22:09:43 +0000
Message-ID: <107348.rc547530926@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.638eefae70a0@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.638eefae70a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547530926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/microdnf/default.nix b/pkgs/tools/package-management/microdnf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = version;
> +    sha256 = "0a7lc3qsnblvznzsz3544l3n84184xi85zf7c3m3jhnmpmxsg39h";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config cmake gettext libdnf ];
> +  buildInputs = [ libdnf glib libpeas libsmartcols ];
> +
> +  # Remove manpage generation which dies because of meson issues addressed in postInstall.

This comment is disconnected now since there is not `postInstall` and `meson` is not used at all. Maybe see if replacing `cmake` for `meson` and `ninja` actually fixes the issue.
