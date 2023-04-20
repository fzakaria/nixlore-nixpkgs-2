From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 20 Apr 2023 06:22:13 +0000
Message-ID: <225513.c1515775613@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1515775613
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is mostly ready to go, so it would be great if we could get some review underway. I'm not sure who the best reviewer(s) would be?

I have one more idea that might make this even better, though I'm not sure how well it would work--maybe Julia experts can chime in. The idea is to do precompilation on a per-package basis rather than a per-depot basis, so that we don't repeatedly precompile the same things when building different variations of a depot. We'd need to create per-package precompilation derivations, and then combine them into the depot's `compiled/` directory at depot build time. I think the tricky part is that Julia `.ji` have 2 "slugs" that are historically kind of fiddly, depending on things like the modification time of the input files.
