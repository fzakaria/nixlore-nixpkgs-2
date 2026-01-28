From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Wed, 28 Jan 2026 05:48:40 +0000
Message-ID: <94937.c3809137432@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-3809137432
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what @doronbehar hoped I'd bring to this, so I'll just think out loud. (Sorry--I realize this may be frustrating at this point in this PR's life.)

1. The original motivating issue says:

    > The POSIX standard's idea with this is that shell scripts and other programs that invoke commands can set their $PATH to this system default value if they care about security and want to be sure to use only known-good system utilities and not anything a local user might have overridden in their own `$PATH`.
    
    and under bullet 2 in the proposed solution, also adds:
    
    > the default profile binaries directory should be added to `_CS_PATH` – at the end, so it won't be possible to override any system default packages already present.
    
    I think maybe this issue/PR combo just spent so long lost in the couch cushions that this bit wasn't in focus when shelvacu   suggested re-adding `/usr/bin:/bin` to the end of `_CS_PATH`, but I think I agree with your original assessment that the profile path belongs at the end?

    (I haven't convinced myself how much this matters, but the imperatives of NixOS and other Nix-using systems seem to be in tension here. The current location wouldn't override "system default packages" on NixOS, but it would on any other system. I imagine splash damage from this would be fairly small even as implemented, but reordering should address it.)

2. POSIX or not, a grab-bag of unspecified dependencies does seem to be swimming against "the Nix way". 

    (I don't see this as your problem to fix here--the existing patch has already been doing a form of this since 2013--but I do wonder if we should be doing something more opinionated to encourage more determinism. I'd probably be packaging the scripts and patching the getconf invocations out, myself.)
