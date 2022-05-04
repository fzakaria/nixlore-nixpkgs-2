From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [21.11] llvmPackages_14: 14.0.0rc1 -> 14.0.1
Date: Wed, 04 May 2022 20:33:52 +0000
Message-ID: <171556.c1117887268@nixpkgs.nixlore.dev>
In-Reply-To: <171556@nixpkgs.nixlore.dev>
References: <171556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171556#issuecomment-1117887268
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos that is fine, but it is not just one commit, but this list:

Yes, that's fine ;)

> Can you provide some guidance how to proceed with these?

I usually do one of two things (after examining the commit):
a) I don't cherry-pick the commit (because it's optional, requires other commits with major changes, etc.)
b) I only cherry-pick the relevant changes (i.e., pkgs/development/compilers/llvm/14 in this case; requires a bit of Git fu) and make it clear in the commit message (e.g., by changing `openmp: new fix-find-tools patch` to `llvmPackages_14.openmp: new fix-find-tools patch`)
Edit: Oh, and if the commit requires changes to other files that could be considered breaking or require `staging`, I usually leave them out (unless they provide important fixes vs. new features, etc.).

In this case I didn't cherry-pick any of those commits since NixOS 22.05 is imminent and I only care about Chromium but it's of course fine to backport those commits.
