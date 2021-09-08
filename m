From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.4pre20210802_47e96bb -> 2.4pre20210908_3c56f62
Date: Wed, 08 Sep 2021 10:00:05 +0000
Message-ID: <136463.c915097810@nixpkgs.nixlore.dev>
In-Reply-To: <136463@nixpkgs.nixlore.dev>
References: <136463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136463#issuecomment-915097810
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a problem with going forward a bit more (when I filed the PR I just used the latest rev of master :)), it should be tested 
by a few people before merging it.

However, the Darwin thing is indeed an issue, but neither do I own a Mac nor do I have the capacity to look into this currently. So @ncfavier I guess the easiest thing to do is to set `nix.package = pkgs.nixUnstable.overrideAttrs (old: /* ... */)` and modify the source accordingly if you really need the bugfix you linked (the only rebuild will be `nixUnstable` itself then and that doesn't take too much time, so it shouldn't be such a big deal).
