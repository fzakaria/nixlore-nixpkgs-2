From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 19:09:57 +0000
Message-ID: <177693.c1156828840@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#issuecomment-1156828840
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What features of GNU findutils do we need that Busybox's find doesn't have?

Just `-execdir`, which I used out of habit.  It isn't needed here because TOCTOU attacks on nix's builders' temporary directories (`/tmp/nix-build-*`) shouldn't be possible.

> Could there be reasons for people to want to use find from busybox?

I'm not sure.  But it can't hurt.

> Would it be possible to make setup.sh compatible with both?

Sure: https://github.com/NixOS/nixpkgs/pull/177789
