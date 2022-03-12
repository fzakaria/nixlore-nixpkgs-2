From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sat, 12 Mar 2022 02:03:27 +0000
Message-ID: <162063.c1065788005@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1065788005
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to review without the backwards compatibility, you can check https://github.com/martinetd/nixpkgs/blob/logrotate_post_cleanup/nixos/modules/services/logging/logrotate.nix out -- it's the very same branch with one extra commit that removes all the cruft, so the final file can be easier to review.

I'm all for deprecating old API but there should be at least one release in between, e.g. release 22.05 with compat and then rip it out in half a year after people have had time to see the warnings when they upgraded. I think upgrades should be as painless as possible to get it over with, and give time to fix warnings later when there's less going on all at once.


It's still quite complex frankly -- the config file syntax is a mess in the first place so we can't use any common generator, and ordering being semantically important requires jumping through some hoops with priority, but it's probably a bit better than the current state... :|
