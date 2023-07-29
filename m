From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: omit adding `-D_FORTIFY_SOURCE` if it would cause redefinition
Date: Sat, 29 Jul 2023 19:49:28 +0000
Message-ID: <246067.c1656857313@nixpkgs.nixlore.dev>
In-Reply-To: <246067@nixpkgs.nixlore.dev>
References: <246067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246067#issuecomment-1656857313
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW we already inspect `params` in `add-hardening.sh` for the `-pie` option, and in `cc-wrapper.sh` we quite extensively parse the `params` and change our behaviour based on it.

As for it "being annoying" it's a bit of an understatement - there are some packages where it doubles the size of the build log.

But failing that, a more comprehensive solution may be to move `-D_FORTIFY_SOURCE` additions to a suffixed `hardeningCFlags`-alike, though at that point we're overriding the build system's choice. Perhaps that's fine, but there's bound to be at least a few packages that causes problems with.

Anyway, let's keep more general discussion of other possible solutions on #224822
