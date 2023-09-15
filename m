From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Fri, 15 Sep 2023 13:37:29 +0000
Message-ID: <253876.c1721298239@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1721298239
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm, I'd like another more sudo-related maintainer to look over aswell

Unfortunately, there doesn't seem to be anyone who commits to the `sudo` module on a regular basis; I'd have requested a review from them otherwise.  Eelco and @delroth are the listed maintainers for the `sudo` drv, so they might have expertise to provide?

This *should* not introduce any (functional) change in the generated `sudoers` for extent configs: `security.sudo.package` can't be `sudo-rs` without tripping an assertion, and the new options default to the previous behavior.  The one edge-case where that isn't quite true is documented as a breaking change, but I expect it to be extremely rare (if it affects anyone at all), and even then there's no functional change if rules appear before `root`'s, as long as those rules are for other users.

That said, I would appreciate reviews by other developers, as I expect the vast majority of users to have sudo enabled.
