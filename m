From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (luksroot.nix) Add an option to request a pin when unlocking FIDO2 authenticator
Date: Sun, 31 Oct 2021 10:56:30 +0000
Message-ID: <141824.c955677979@nixpkgs.nixlore.dev>
In-Reply-To: <141824@nixpkgs.nixlore.dev>
References: <141824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141824#issuecomment-955677979
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just by talking about it in my previous comment, I managed to figure out I needed the unstable fido2luks, I managed to do that by downloading https://github.com/NixOS/nixpkgs/commit/5ebb1dca9bb as zip (to avoid rebuilding every single package) and copy the `master` fido2luks to that commit, and adding my requires-pin branch on top of it.

However, it still doesn't work! It turns out you don't have a tty on initrd. I have to update my branch to use `read` or something. See https://github.com/shimunn/fido2luks/issues/14#issuecomment-680178277 for more info on that matter.
