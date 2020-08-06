From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfrotz: init at 2.52
Date: Thu, 06 Aug 2020 19:16:24 +0000
Message-ID: <94463.rc466631386@nixpkgs.nixlore.dev>
In-Reply-To: <94463.rc466618231@nixpkgs.nixlore.dev>
References: <94463@nixpkgs.nixlore.dev> <94463.rc466618231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94463#discussion_r466631386
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sfrotz/default.nix b/pkgs/games/sfrotz/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      formats are supported when packaged in Blorb container files or optionally
> +      from individual files.
> +    '';
> +    homepage = "https://davidgriffith.gitlab.io/frotz/";
> +    changelog = "https://gitlab.com/DavidGriffith/frotz/-/raw/${version}/NEWS";
> +    license = licenses.gpl2;
> +    maintainers = with stdenv.lib.maintainers; [ ddelabru ];
> +    platforms = platforms.all;

Oh gosh, yeah, looking back over this I think no one has actually built the SDL interface on darwin (unlike the curses interface). Changed it to linux-only.
