From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 07 Sep 2021 02:25:17 +0000
Message-ID: <120761.rc703133042@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621104180@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621104180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r703133042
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

Also, I ran some builds to compare closure size:

- All options false -> 583mb
- Current default options -> 832mb
- All options true -> 1.5gb

Nearly doubling the closure size in order to install the dependencies of all the plugins (which are disabled by default) seems crazy. Especially when there's no reason to believe upstream is done adding plugins.

Also, particularly for the optional python dependencies, it seems improbable that they have any effect at build time.
