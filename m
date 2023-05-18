From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oomd: monitor some slices by default
Date: Thu, 18 May 2023 06:02:39 +0000
Message-ID: <225747.c1552473153@nixpkgs.nixlore.dev>
In-Reply-To: <225747@nixpkgs.nixlore.dev>
References: <225747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225747#issuecomment-1552473153
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of the opt-in vs opt-out, we need to cater for 3 user scenarios:

1. uses either GNOME or KDE exclusively
2. uses both one of GNOME/KDE and something else such as sway - chosen at the time of login.
3. uses !GNOME and !KDE exclusively

I would argue that we could check what environments have been enabled and only set `enableUserSlices` to true in that case, but it isn't really following the principle of least surprise.

I'd say make it opt-in.
