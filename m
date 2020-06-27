From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: uvloop: fix build on all platforms
Date: Sat, 27 Jun 2020 19:38:07 +0000
Message-ID: <91488.c650610505@nixpkgs.nixlore.dev>
In-Reply-To: <91488@nixpkgs.nixlore.dev>
References: <91488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91488#issuecomment-650610505
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer - looks like the upstream HEAD now [has a fix](https://github.com/MagicStack/uvloop/pull/346/files) for the `test_sock_cancel_add_reader_race` test, in response to your feedback. It would definitely be nice to drop the workaround in nixpkgs.

The issue here, though, is with [a different failing test](https://github.com/MagicStack/uvloop/issues/330) (which also has an unreleased upstream fix). So the obvious options seem to be:

 - drop both workarounds, pull in the latest dev commit, and trust that it's stable enough
 - add a temporary workaround for this second issue (the current PR contents)

The first option doesn't seem totally outrageous - the dev branch was named `0.15.0.dev0` [in October](https://github.com/MagicStack/uvloop/commit/35f82506d19ef2602053304b36b93d06111d25af), and subsequent commits [look like stability fixes](https://github.com/MagicStack/uvloop/commits/master). But I have no idea what behaviour might have changed since the `0.14.0` release that other packages think they're depending on.

Which option would you prefer? I'm happy to update the PR if it's the first one (or a totally different solution).
