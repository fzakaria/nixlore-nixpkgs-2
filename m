From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: use PyPI tarball
Date: Sat, 28 Aug 2021 09:49:29 +0000
Message-ID: <136010.rc697845900@nixpkgs.nixlore.dev>
In-Reply-To: <136010.patch.0a7137a2dfe0@nixpkgs.nixlore.dev>
References: <136010@nixpkgs.nixlore.dev> <136010.patch.0a7137a2dfe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136010#discussion_r697845900
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -38,16 +34,13 @@ buildPythonPackage rec {
>          ++ lib.optional phantomjsSupport phantomjs2;
>      in [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];

```suggestion

  # build_lazy_extractors assumes this directory exists
  # but it is not present in the pypi package
  postPatch = ''
    mkdir -p ytdlp_plugins/extractor
  '';
```

this should fix lazy extractors, taken from #133762
