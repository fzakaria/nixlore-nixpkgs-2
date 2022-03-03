From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Allow read access to /etc
Date: Thu, 03 Mar 2022 02:08:00 +0000
Message-ID: <151642.c1057588051@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642#issuecomment-1057588051
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not that worried about things reading /etc - that's what the directory is for.

Several other units in NixOS (including tor) add the whole of `/etc` (which gets generated and managed by nixos, with most files residing in the nix store). One reason I would prefer /etc is that it's not easy to predict which files may be necessary. Your example, for example (heh), doesn't include `/etc/nsswitch.conf` and `/etc/hosts`, which all are relevant to name service resolution.
