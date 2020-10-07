From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Wed, 07 Oct 2020 00:30:11 +0000
Message-ID: <96051.rc500670086@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r500670086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/default.nix b/pkgs/tools/misc/swaglyrics/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  preBuild = "export HOME=$NIX_BUILD_TOP";
> +
> +  # disable tests which touch network
> +  disabledTests = [
> +     "test_database_for_unsupported_song"
> +     "test_that_lyrics_works_for_unsupported_songs"
> +     "test_that_get_lyrics_works"

```suggestion
     "test_that_get_lyrics_works"
     "test_lyrics_are_shown_in_tab"
```
```
requests.exceptions.ConnectionError: HTTPSConnectionPool(host='genius.com', port=443): Max retries exceeded with url: /Taylor-Swift-Blank-Space-lyrics (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7ffff5a37850>: Failed to establish a new connection: [Errno -2] Name or service not known'))
```
