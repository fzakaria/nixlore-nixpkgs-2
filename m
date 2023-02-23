From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.2 -> 14.21.3, 16.19.0 -> 16.19.1, 18.14.0 -> 18.14.1, 19.6.0 -> 19.6.1
Date: Thu, 23 Feb 2023 16:30:55 +0000
Message-ID: <216771.c1442076965@nixpkgs.nixlore.dev>
In-Reply-To: <216771@nixpkgs.nixlore.dev>
References: <216771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216771#issuecomment-1442076965
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay. I think it's safe to send node updates to `master` since it's _just_ <1000 rebuilds and in some cases it just updates the shebang. However, if you want to check whether a change doesn't cause a major breakage or you feel it's not urgent enough, you can send it to staging.

While I think they are safe to send to `master` from a rebuild count standpoint (and CVE fixes should definitely go to `master`), it would be nice to send non-security-fixes to `staging` since Node.js takes forever to build locally

I've known several people (including myself) to pull from `master` when preparing a PR or fixing merge conflicts, but end up having to wait an hour or two rebuilding Node.js if it went straight to `master` and Hydra hadn't built/cached it yet

Thoughts?

(edit: To be completely clear, my comments around non-security-updates going to `staging` are related to #217783, not to this PR since this was a security fix)
