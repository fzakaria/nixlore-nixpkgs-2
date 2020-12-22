From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 20:41:34 +0000
Message-ID: <107348.rc547497740@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547476631@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547476631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547497740
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/microdnf/default.nix b/pkgs/tools/package-management/microdnf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "rpm-software-management";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0a7lc3qsnblvznzsz3544l3n84184xi85zf7c3m3jhnmpmxsg39h";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig pcre glib libpeas cmake gettext libsmartcols help2man libdnf ];
> +  buildInputs = [ meson ];

Oh, interesting! I was wondering about that!
I think I'll drop meson since libdnf is cmake only and that way we only have to touch one of them.
