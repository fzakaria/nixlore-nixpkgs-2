From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: fix cross-compilation
Date: Mon, 23 May 2022 09:20:16 +0000
Message-ID: <174049.c1134411618@nixpkgs.nixlore.dev>
In-Reply-To: <174049@nixpkgs.nixlore.dev>
References: <174049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174049#issuecomment-1134411618
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have the same effect as the previously added `STRIP=` in makeFlags, as far as I can tell (didn't research in any way, but strong assumption), the flag was just renamed from `STRIP` to `STRIP_OPTS`.

Since it's now conditional on cross-compiling, it shouldn't affect _any_ native packages.

I don't really mind if we do this now or after the release (possibly with a backport). If we do it after the release I will make it unconditional again. I'm not in a rush. But I saw it broke on staging-next where master was fine, and I'm trying to keep cross regressions low.
