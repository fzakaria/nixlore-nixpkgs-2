From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 27 Apr 2021 11:45:54 +0000
Message-ID: <120761.rc621130029@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621104180@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621104180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r621130029
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, lastfmSupport ? false
> +, lyricsManiaSupport ? false
> +, lyricsWikiSupport ? false
> +, multimediaKeySupport ? false
> +, musicBrainzSupport ? false
> +, podcastSupport ? false
> +, streamripperSupport ? false
> +, wikipediaSupport ? false

Maybe? The options I defaulted to false are all plugins that are disabled by default and can be enabled in the gui so the only real consequence is closure size. If they're all going to be true by default perhaps they should be renamed `disableX ? false` per [this discussion](https://discourse.nixos.org/t/naming-optional-features-and-dependencies-in-nixpkgs-enablefoo-usefoo-withfoo-supportfoo-foosupport-or/9753/3).
