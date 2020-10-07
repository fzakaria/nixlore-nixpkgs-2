From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Wed, 07 Oct 2020 04:30:06 +0000
Message-ID: <96051.rc500730855@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r500730855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/default.nix b/pkgs/tools/misc/swaglyrics/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  preBuild = "export HOME=$NIX_BUILD_TOP";
> +
> +  # disable tests which touch network
> +  disabledTests = [
> +     "test_database_for_unsupported_song"
> +     "test_that_lyrics_works_for_unsupported_songs"
> +     "test_that_get_lyrics_works"
> +     "test_lyrics_are_shown_in_tab"

not sure why this didn't fail in the other review, but it does do a get
```suggestion
     "test_lyrics_are_shown_in_tab"
     "test_songchanged_can_raise_songplaying"
```
