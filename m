From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazpaint: init at 7.1.3
Date: Sun, 02 Aug 2020 05:58:09 +0000
Message-ID: <92284.rc464036017@nixpkgs.nixlore.dev>
In-Reply-To: <92284.rc464034521@nixpkgs.nixlore.dev>
References: <92284@nixpkgs.nixlore.dev> <92284.rc464034521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92284#discussion_r464036017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/lazpaint/default.nix b/pkgs/applications/graphics/lazpaint/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    sha256 = "1sfb5hmhzscz3nv4cmc192jimkg70l4z3q3yxkivhw1hwwsv9cbg";
> +  };
> +
> +  nativeBuildInputs = [ lazarus fpc makeWrapper ];
> +
> +  buildInputs = [ pango cairo glib atk gtk2 libX11 gdk-pixbuf ];
> +
> +  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";

@Mic92 Looks like, lazarus needs some care
