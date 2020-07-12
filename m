From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 14:39:31 +0000
Message-ID: <92936.c657230795@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-657230795
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli thank you for your thorough review! I agree with most of your points and will update the PR.

Yes, the way `pinentry` is configured is weird and idiosyncratic.

The gnupg nix package sets a hardcoded absolute path to pinentry.  This works ok because programs like `gpg-agent` have a `--pinentry-program` command-line option to choose a different pinentry at runtime, as well as config file options and suchlike. This means that the `gnupg` nixos module can allow the user to configure their choice of pinentry program easily, even if the underlying `gnupg` package has a hardcoded pinentry path as a default value.

yubikey-agent pulls pinentry from PATH, and it does so in a 3rd party module ([it's actually within `gopass`](https://pkg.go.dev/github.com/gopasspw/gopass/pkg/pinentry?tab=doc)), which [makes it incredibly awkward to patch an absolute path to pinentry instead](https://discourse.nixos.org/t/patching-dependencies-in-go-modules/7972).  yubikey-agent also offers no way to choose a pinentry program at runtime other than by putting the desired one first in PATH.  It has some code to dispatch to a different binary name on different OSes (`pinentry.exe` on windows, `pinentry-mac` on macOS, `pinentry` otherwise) but on non-macOS unixes it basically assumes the underlying distribution will provide an appropriate `pinentry`, in the PATH.  In fairness this is the case with most distributions, but with nix it's completely against the philosophy.

I'm not sure I can think of a better alternative.
