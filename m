From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.3.0 -> 11.4.0
Date: Sat, 03 Jun 2023 15:35:09 +0000
Message-ID: <235728.c1575026418@nixpkgs.nixlore.dev>
In-Reply-To: <235728@nixpkgs.nixlore.dev>
References: <235728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235728#issuecomment-1575026418
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, targeting `master` should be totally fine.

`darwin` patches usually need to be updated to include minor version:

```
      ++ optionals stdenv.isDarwin [
        (fetchpatch {
          # There are no upstream release tags in https://github.com/iains/gcc-11-branch.
          # 2d280e7 is the commit from https://github.com/gcc-mirror/gcc/releases/tag/releases%2Fgcc-11.3.0
          url = "https://github.com/iains/gcc-11-branch/compare/2d280e7eafc086e9df85f50ed1a6526d6a3a204d..gcc-11.3-darwin-r2.diff";
          sha256 = "sha256-LFAXUEoYD7YeCG8V9mWanygyQOI7U5OhCRIKOVCCDAg=";
        })
      ]
```

`11.4` tag seems to be present: https://github.com/iains/gcc-11-branch/releases/tag/gcc-11.4-darwin-r0 . Worth a try?
