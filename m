From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] gitlab: 13.0.14 -> 13.6.0
Date: Sat, 28 Nov 2020 23:46:23 +0000
Message-ID: <104587.c735306040@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587#issuecomment-735306040
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just also FYI for the gitaly issue for anybody who's not already familiar with nixpkgs overlays, adding this to your nixos configuration will fix gitlab until #104896 is merged:
```
  # HACK: gitaly in nixos-20.09 requires git 2.29, which isn't yet in 20.09.
  # Remove when https://github.com/NixOS/nixpkgs/pull/104896 is merged.
  nixpkgs.overlays = [
    (self: super: {
      git = super.git.overrideAttrs (old: rec {
        version = "2.29.2";
        src = self.fetchurl {
          url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
          sha256 = "1h87yv117ypnc0yi86941089c14n91gixk8b6shj2y35prp47z7j";
        };
      });
    })
  ];
```
