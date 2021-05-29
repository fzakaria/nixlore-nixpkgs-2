From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix build on aarch64-darwin
Date: Sat, 29 May 2021 16:34:11 +0000
Message-ID: <124571.c850861263@nixpkgs.nixlore.dev>
In-Reply-To: <124571@nixpkgs.nixlore.dev>
References: <124571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124571#issuecomment-850861263
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the build issue which your are fixing presenting itself like this?

```
configure: error: The include files (AppKit/AppKit.h etc) that
are required for a Nextstep build are missing or cannot be compiled.
Either fix this, or re-configure with the option '--without-ns'.
error: builder for '/nix/store/42nxg2bmhpqir9w2b6lrafy79qp6i5lj-emacs-27.2.drv' failed with exit code 1;
       last 10 log lines:
       > configure: WARNING: AppKit/AppKit.h: see the Autoconf documentation
       > configure: WARNING: AppKit/AppKit.h:     section "Present But Cannot Be Compiled"
       > configure: WARNING: AppKit/AppKit.h: proceeding with the compiler's result
       > configure: WARNING:     ## ------------------------------------ ##
       > configure: WARNING:     ## Report this to bug-gnu-emacs@gnu.org ##
       > configure: WARNING:     ## ------------------------------------ ##
       > checking for AppKit/AppKit.h... no
       > configure: error: The include files (AppKit/AppKit.h etc) that
       > are required for a Nextstep build are missing or cannot be compiled.
       > Either fix this, or re-configure with the option '--without-ns'.
       For full logs, run 'nix log /nix/store/42nxg2bmhpqir9w2b6lrafy79qp6i5lj-emacs-27.2.drv'.
error: 1 dependencies of derivation '/nix/store/mndj1354g2yz8hxkpiv5f60wkn9fvqpq-emacs-with-packages-27.2.drv' failed to build
```

I tested the preConfigure patch included there (the branch didn't build for me with the other changes), but I have the feeling this isn't related?
