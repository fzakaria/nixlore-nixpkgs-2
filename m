From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Tue, 06 Oct 2020 17:14:09 +0000
Message-ID: <96051.rc500463955@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r500463955
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/default.nix b/pkgs/tools/misc/swaglyrics/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # Skip tests that require network access
> +  patches = [ ./skip_network_test.patch ];
> +  postPatch = ''
> +     sed -i '/test_database_for_unsupported_song/i\\	@unittest.skip\("No network access during checkPhase"\)' tests/test_cli.py
> +     sed -i '/test_that_lyrics_works_for_unsupported_songs/i\\	@unittest.skip\("No network access during checkPhase"\)' tests/test_cli.py
> +     sed -i '/test_that_get_lyrics_works/i\\	@unittest.skip\("No network access during checkPhase"\)' tests/test_cli.py
> +  '';

since you're using pytestCheckHook, this should work
```suggestion
  # disable tests which touch network
  disabledTests = [
     "test_database_for_unsupported_song"
     "test_that_lyrics_works_for_unsupported_songs"
     "test_that_get_lyrics_works"
  '';
```
