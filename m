From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: init at 3.31-2761
Date: Sun, 11 Sep 2022 03:05:42 +0000
Message-ID: <190692.rc967747292@nixpkgs.nixlore.dev>
In-Reply-To: <190692.rc967746770@nixpkgs.nixlore.dev>
References: <190692@nixpkgs.nixlore.dev> <190692.rc967746770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190692#discussion_r967747292
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "NODEKTEC=1"
> +    "NOHIDES=1"
> +    "NOPCSC=1"
> +    "NORIST=1"
> +    "NOVATEK=1"
> +  ] ++ installFlags;
> +
> +  doCheck = false;  # calls out to https://tsduck.io/download/test/...

For example before testing, substitute:
```
    TSUNIT_TEST(testMasterPlaylist);
    TSUNIT_TEST(testMasterPlaylistWithAlternate);
    TSUNIT_TEST(testMediaPlaylist);
```
with empty text in https://github.com/tsduck/tsduck/blob/eddb9c7a4f7f3aeac40713758f550c98426b148d/src/utest/utestHLS.cpp#L57-L59
