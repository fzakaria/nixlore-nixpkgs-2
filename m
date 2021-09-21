From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Tue, 21 Sep 2021 05:43:43 +0000
Message-ID: <137197.c923646838@nixpkgs.nixlore.dev>
In-Reply-To: <137197@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#issuecomment-923646838
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has solved a few issues I was having with the Nix daemon on the `release-21.05` branch.

First, I was running into NixOS/nix#5089, of course.

I applied the `nix.sandboxPaths = [ "/var/run/nscd/socket" ];` workaround, but then I started running into the issue described in the following commit on my remote builders: https://github.com/NixOS/nix/commit/11882d7c7ce3b6dc51dd7c0536f9662dc254ac0a .

These build failures happened when running the `installCheck` phase of building the `nixStable` package on my remote build machines (but not on my main Hydra machine). However, that commit (which supposedly fixes the `No user exists for uid ...` error) seems to only be applied on `nixUnstable`, but not `nixStable` (which I was running on my remote build machines), hence the build failures.

I then tried running `nixUnstable` on my remote build machines, but then I started running into NixOs/nix#5270.

(Backporting) this PR, removing the workaround and going back to `nixStable` has fixed all of the above issues for me, as far as I can tell.
