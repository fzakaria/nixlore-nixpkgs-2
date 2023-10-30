From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Mon, 30 Oct 2023 23:00:18 +0000
Message-ID: <242359.c1786178169@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1786178169
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@atemu closure size goes down by a few MB, seemingly because intel-media-sdk is not a direct dependency, but it would be found at runtime by the new onevpl dependency. Which now that I think about it, that will probably cause problems for uses depending on intel-media-sdk playback or rendering due to library search paths? see @J-Swift's work adding the necessary environment variable:

```nix
ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [oneVPL-intel-gpu intel-media-sdk]);
```

here's the [output of `nix path-info`](https://gist.github.com/evanrichter/6e0fabc824a8abd4e8ca144d8e4bf510) to get closure sizes of the two builds

@PJungkamp I pulled in your commit for ffmpeg, hope that's ok!

~~also looks like I rebased too far once... need to remove that first commit~~
