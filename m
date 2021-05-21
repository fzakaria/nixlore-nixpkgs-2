From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: support cross-compilation by disabling perl support
Date: Fri, 21 May 2021 10:47:45 +0000
Message-ID: <123713.r665333634@nixpkgs.nixlore.dev>
In-Reply-To: <123713@nixpkgs.nixlore.dev>
References: <123713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123713#pullrequestreview-665333634
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've verified that this fixes the cross-compilation and disabling the Perl support in that case good to me (IIRC Perl is mainly required for interactive scripts like `git add -{i,p}` and some porcelain commands like git-blame and git-send-email - but the essential stuff should work without Perl and upstream is currently rewriting (all?) Perl scripts in C).

Note: This breaks instantiating `pkgsCross.aarch64-multiplatform.gitFull` but that is to be expected and given that `gitFull` likely won't cross-compile it seems better if this fails early.

Reviewed-by: primeos <primeos@users.noreply.github.com>
