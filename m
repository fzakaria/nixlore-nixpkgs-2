From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Thu, 07 Apr 2022 23:30:23 +0000
Message-ID: <167785.c1092299434@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1092299434
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Effectively, `MOZ_DISABLE_CONTENT_SANDBOX=1`works like a charm. What's causing the sandbox to fail? I found some Gentoo bug reports that seem to suggest the issue is with the sandboxing level, but they are patching it on the glib side. Compiling glib without FAM does the trick, and it seems other distroes do the same. Looks like it's not the first time happening.
https://bugs.gentoo.org/show_bug.cgi?id=828070

**EDIT:** it seems it's due to a seccomp filter and a bad check. They are trying to patch it upstream.
https://sourceware.org/bugzilla/show_bug.cgi?id=28752#c2
