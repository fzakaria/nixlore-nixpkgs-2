From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling.src: fix build on case-sensitive filesystems
Date: Wed, 23 Dec 2020 04:06:46 +0000
Message-ID: <107431.c749918517@nixpkgs.nixlore.dev>
In-Reply-To: <107431@nixpkgs.nixlore.dev>
References: <107431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107431#issuecomment-749918517
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. I think there are two things that need to be handled. The first is with case-sensitive filesystems in which the directories are split, and the second is with case-insensitive filesystems where the result is non-deterministic (the canonical name is either lowercase or camelcase). Maybe something like this. It seems to work on my case-insensitive macOS and my case-sensitive linux.


```nix
fetchzip {
  url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
  sha256 = "0000000000000000000000000000000000000000000000000000"; # for testing
  postFetch = ''
    # Get rid of case conflicts
    mkdir $out

    # The archive contains both `src/opendirectory` and `src/OpenDirectory`,
    # pre-create the directory to choose the canonical case on
    # case-insensitive filesystems.
    mkdir -p $out/src/OpenDirectory

    cd $out
    tar -xzf $downloadedFile --strip-components=1
    rm -r $out/src/libm

    # If `src/opendirectory` and `src/OpenDirectory` refer to different
    # things, then combine them into `src/OpenDirectory` to match the result
    # on case-insensitive filesystems.
    if [ "$(stat -c %i src/opendirectory)" != "$(stat -c %i src/OpenDirectory)" ]; then
      mv src/opendirectory/* src/OpenDirectory/
      rmdir src/opendirectory
    fi
  '';
}
```
