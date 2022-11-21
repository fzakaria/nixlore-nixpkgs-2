From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 21:07:08 +0000
Message-ID: <195606.c1322642043@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1322642043
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chain refers to the recursive dependency of each version of the crystal package. In order to build 1.6 you need 1.5 and for that 1.4 and for that 1.3 etc.

That's not really necessary. All current releases should be able to bootstrap from 1.0 (every package version could use `binary = binaryCrystal_1_0`). That's not necessarily gonna stay that way for future releases, but there will always be a range of releases that can be built from a previous one without requiring intermediaries
