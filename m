From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package npm separately, or allow override in nodejs packages
Date: Tue, 21 Nov 2023 19:46:36 +0000
Message-ID: <129632.c1821576965@nixpkgs.nixlore.dev>
In-Reply-To: <129632@nixpkgs.nixlore.dev>
References: <129632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129632#issuecomment-1821576965
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I'm back again after realizing that there doesn't seem to be any way of installing the current version of `npm` with a stable version of `node`. Node 20 ships with npm v9, but the most recent version of npm is v10.~ No, I am wrong -- `nodejs_20` comes with npm v10. For some reason I was stuck on an old pinned version of nixos-unstable.

Edit: I am not really sure how I would go about fixing this, since it's a structural issue whose fix could cause mass rebuilds and would probably require some planning to figure out how to avoid breaking changes.

Edit 2: I wonder if there other languages supported in Nixpkgs with their own package managers whose versions can be changed independently, for which we could use as prior art for addressing the issue here. It looks like PHP suffers from the same issue -- its package manager Composer should not be tied to specific PHP versions, but similarly to Node, is available as e.g. `php81Packages.composer`.
