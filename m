From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix static environ method in tornado
Date: Wed, 20 Sep 2023 09:10:32 +0000
Message-ID: <253564.c1727301868@nixpkgs.nixlore.dev>
In-Reply-To: <253564@nixpkgs.nixlore.dev>
References: <253564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253564#issuecomment-1727301868
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @renesat This patch not works for me, not sure why.

Do you update nixpkgs to master? I don't know patch on develop channel or not. You can try manualy add patch like this (as I remember):
```nix
      nixpkgs.overlays = [(
        final: prev: {
          calibre-web = prev.calibre-web.overrideAttrs (old: {
            patches = old.patches ++ [./patches/static_environ.patch];
          });
        }
      )];
```
