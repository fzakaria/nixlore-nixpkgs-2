From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Tue, 28 Jun 2022 18:52:22 +0000
Message-ID: <179159.c1169102161@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1169102161
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for those of you at home on aarch64-darwin eagerly awaiting this getting into `unstable`, the following overlay should do the trick for now:

```
_: { python3, lib, ... }: {
  python3Packages = (python3.override {
    packageOverrides = _: { urllib3, ... }: {
      urllib3 = urllib3.overrideAttrs ({ passthru, ... }: {
        passthru = passthru // {
          optional-dependencies =
            lib.filterAttrs (n: _v: n != "secure")
            passthru.optional-dependencies;
        };
        propagatedBuildInputs = passthru.optional-dependencies.brotli;
      });
    };
  }).pkgs;
}
```

> This will just fix packages that require urllib3 which are not that many. pyopenssl has still many other usages and this PR will probably not fix most of your issues.

well, there's yt-dlp for starters

then, a cursory review of transitive build dependencies on urllib3 via sphinx on my machine alone:

- mpd
- qemu
- ghc
  - by extension, **literally every single haskell package**

i offer as friendly advice that dismissive handwaving in the comments of a PR that addresses breakage *you introduced* is a *monumentally* bad look, especially for a member of @NixOS
