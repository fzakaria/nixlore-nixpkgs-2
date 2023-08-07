From: "Cu3PO42" <Cu3PO42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell autocomplete error for zfs
Date: Mon, 07 Aug 2023 09:10:04 +0000
Message-ID: <247290.c1667487620@nixpkgs.nixlore.dev>
In-Reply-To: <247290@nixpkgs.nixlore.dev>
References: <247290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247290#issuecomment-1667487620
X-GitHub-Login: Cu3PO42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue. However, this is a bug in upstream, which they have fixed but not yet cut a release for. It should be fixed as soon as they release either 3.6.2 or 3.7.0 and nixpkgs updates to that version. In the meantime, I have chosen to simply apply the patch manually in my config. A possible way to do that is as follows:
```
  nixpkgs.overlays = [
    (final: prev: {
      fish = prev.fish.overrideAttrs (o: {
      patches = (o.patches or [ ]) ++ [
        (pkgs.fetchpatch {
          name = "fix-zfs-completion.path";
          url = "https://github.com/fish-shell/fish-shell/commit/85504ca694ae099f023ae0febb363238d9c64e8d.patch";
          sha256 = "sha256-lA0M7E/Z0NjuvppC7GZA5rWdL7c+5l+3SF5yUe7nEz8=";
        })
      ];
    });
    })
  ];
```
