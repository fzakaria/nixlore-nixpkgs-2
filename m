From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: better mod support
Date: Fri, 04 Nov 2022 01:57:51 +0000
Message-ID: <198835.c1302864175@nixpkgs.nixlore.dev>
In-Reply-To: <198835@nixpkgs.nixlore.dev>
References: <198835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198835#issuecomment-1302864175
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn the selene.nix file is running on my 22.05 VPS (if you want to see it in action), I'm planning on setting up a GitHub Action to auto update the mod.nix file in my repo, the goal here is to make it easier to keep the package up to date, and make a full modded server setup easier. It's impossible to override the current package to keep it up to date between nixpkg merges (factorio is 10 versions out of date on 22.05), or I need some obscure nix feature I'm unaware of to override the variable in the let clause.

I think "leaf" packages like this should be aggressively rolling release even on stable nixos, since breaking changes aren't going to effect downstream packages, and the stale package is more likely to cause compatibility issues with clients who use Steam for example, But this is a good compromise option in the mean time.
