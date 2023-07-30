From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Sun, 30 Jul 2023 11:04:49 +0000
Message-ID: <224822.c1657109593@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1657109593
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #246067, @amjoseph-nixpkgs and @emilazy seem to prefer the alternative idea of _appending_ our `-D_FORTIFY_SOURCE` flag, however I'm a bit concerned about how `few` things cc-wrapper currently adds to the end of the command line. The general pattern is to let the submitted command-line "win".

In particular I'm thinking less about cc as used in derivations, but more cc used as a command-line development tool. Trying to test something with e.g. `-D_FORTIFY_SOURCE=0` and having it silently disobeyed would be a confusing and annoying behaviour to developers. Sure, you can control it with the `NIX_HARDENING_ENABLE` env var.. but only if you know about it.

Still, I'll put up a PR with that approach..
