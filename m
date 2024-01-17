From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 17 Jan 2024 11:00:22 +0000
Message-ID: <209941.c1895575951@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-1895575951
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, ok, now I get why mlt in kdenlive builds fine: in `pkgs/top-level/qt5-packages.nix`, there is 
```
  mlt = pkgs.mlt.override {
    qt = qt5;
  };
```
so KDEnlive is using the one with Qt, explaining why it is not failing to build.

When I have a bit more time, I will try to see if qt is really needed, and if it is needed I will maybe enable glaxnimate only if qt is not null (throwing an error would break the current version, so I'm thinking it might not be the best idea).
