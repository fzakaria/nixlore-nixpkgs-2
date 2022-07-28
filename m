From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: do no depend on buildPackages.pipewire
Date: Thu, 28 Jul 2022 07:24:23 +0000
Message-ID: <183193.c1197766137@nixpkgs.nixlore.dev>
In-Reply-To: <183193@nixpkgs.nixlore.dev>
References: <183193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183193#issuecomment-1197766137
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to avoid using emulation except where absolutely necessary.  One major disadvantage to qemu-user emulation is that it doesn't work reliably cross-OS, only cross-architecture.  In macOS->Linux cross-compilation, or Linux->NetBSD cross-compilation, both of which AIUI are well-supported in Nixpkgs, we have no defined emulator.  Another is that user-mode emulation is incomprehensive and imperfect, and so the more we use it the more we're opening ourselves up to QEMU bugs.

Maybe instead in this case we could build a very minimal build pipewire?  But even if we can't, I don't think we should use emulators here since we have an alternative.
