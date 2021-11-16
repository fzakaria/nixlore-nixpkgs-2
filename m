From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardpeek: fix build on darwin
Date: Tue, 16 Nov 2021 20:09:46 +0000
Message-ID: <146210.rc750624369@nixpkgs.nixlore.dev>
In-Reply-To: <146210.patch.ef1a0dab00af@nixpkgs.nixlore.dev>
References: <146210@nixpkgs.nixlore.dev> <146210.patch.ef1a0dab00af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146210#discussion_r750624369
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cardpeek/default.nix b/pkgs/applications/misc/cardpeek/default.nix
> @@ -1,29 +1,50 @@
> [...]
> +    repo = "cardpeek";
> +    rev = "cardpeek-${version}";
> +    sha256 = "1ighpl7nvcvwnsd6r5h5n9p95kclwrq99hq7bry7s53yr57l6588";
> +  };
>  
> -    nativeBuildInputs = [ pkg-config autoreconfHook ];
> -    buildInputs = [ glib gtk3 pcsclite lua5_2 curl readline ];
> +  postPatch = ''

You need to only conditionally set this, using e.g. `lib.optionalString stdenv.isDarwin`, else the package ends up depending on `PCSC` on all platforms, which obviously breaks linux.
