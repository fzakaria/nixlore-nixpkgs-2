From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Tue, 19 Apr 2022 09:28:30 +0000
Message-ID: <169183.c1102381451@nixpkgs.nixlore.dev>
In-Reply-To: <169183@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#issuecomment-1102381451
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My 5 cents: If our wordpress support is mediocre and cannot be extended in a declarative fashion with themes/extensions, why are we keeping it in the first place? Then I'll assume that people are better off using a dumb container and Wordpress' auto update functionality.

I think it can be extended in a declarative fashion see https://github.com/NixOS/nixpkgs/pull/135966. I also think that this is beneficial as it allows you to only serve a read only version of the php files so they can't be overwritten that easily. Also it allows you to actually declaratively roll back your system configuration.

There are a few problems though with extensions/themes that write to places they shouldn't or do other weird stuff. But I think this is just normal packaging issues like other packages that e.g. fetch stuff while building etc.

For some (probably quite a few people who don't want to spend the effort to fix their extensions) just serving the upstream php files may be easier yes. But I think it's still beneficial to provide the possibility to do this in a more declarative way.
