From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 31 Mar 2023 12:20:12 +0000
Message-ID: <216737.c1491844868@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1491844868
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test budgie

> I rewrote budgie-control-center using gnome-control-center as base

Hmmm, probably just add the necessary stuff, I find some of the dep weird to appear here, e.g.

- libsoup: I imagine this no longer depends on it? Since e.g. gnome-online-accounts is ported to libsoup_3, this will become something that link against both 2 and 3 otherwise (and that should lead to some crashing)
- tracker-miners (also tracker maybe): The comment says `for search locations dialog` but I haven't found a [cc-search-locations-dialog](https://github.com/GNOME/gnome-control-center/blob/main/panels/search/cc-search-locations-dialog.c) yet.

(Btw is your testing all good right now? We really want this in 23.05)
