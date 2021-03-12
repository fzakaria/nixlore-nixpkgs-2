From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option changeMaxTootChars
Date: Fri, 12 Mar 2021 22:16:04 +0000
Message-ID: <116104.c797787612@nixpkgs.nixlore.dev>
In-Reply-To: <116104@nixpkgs.nixlore.dev>
References: <116104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116104#issuecomment-797787612
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not have this in Nixpkgs, sorry. Even if this wouldn't include a patch file, it would add a feature way beyond the scope of this module.

It is already possible to get what you want with this configuration on the user side (untested):

```nix
{ config, lib, ... }:{
  nixpkgs.overlays = [
    (
      self: super: {
         mastodon = super.mastodon.override {
           srcOverride = lib.fetchgit { ... }; # your Mastodon fork
         };
      }
    )
  ];
  systemd.services.mastodon-web.environment.MAX_TOOT_CHARS = "1312";
}
```
