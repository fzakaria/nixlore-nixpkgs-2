From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 12:06:37 +0000
Message-ID: <209462.c1374459062@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374459062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of this "rebootstrap" principle.  Maybe I'm confused.  You considered adding one gcc rebuild too heavy, but this seems to add a rebuild of all bootstrap tools (including much more than gcc).  Yes, it could be selected by platform, but from my point of view that adds even more complexity.

Rather than this, I'd consider relatively simple update of bootstrap tools for aarch64-linux.  
- Details: trivial switch of default gcc version in the source allows building bootstrap tools including gcc 11 or 12, and we could then switch to bootstrapping from those new tools.  (So far we always let Hydra build new bootstrap tools from some recent-ish nixpkgs master, but this wouldn't be such a significant deviation.)
