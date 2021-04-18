From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Conditionally enable ImageMagick PHP extension
Date: Sun, 18 Apr 2021 01:36:16 +0000
Message-ID: <115372.c821914589@nixpkgs.nixlore.dev>
In-Reply-To: <115372@nixpkgs.nixlore.dev>
References: <115372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115372#issuecomment-821914589
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is in the [discussion of the associated issue](https://github.com/NixOS/nixpkgs/issues/115279#issuecomment-792625822):

> As imagemagick enabled will remain the default, I'd suggest services.nextcloud.disableImagemagick.

I have a slight preference for the `enable` option because it avoids thinking in double negation. However, I don't think we should do incompatible config changes without a good reason (even in unstable). Some documentation that states "please use `enable`" would certainly be a good reason, I think. NixOS option search finds a few `disable` options but not many and half of them are probably just named after what ends up in the config file (i.e. we haven't choosen that name).

In any case, I think "ImageMagick is enabled" should remain the default.

If we want it changed, I can create a PR for that.
