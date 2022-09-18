From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sun, 18 Sep 2022 04:08:34 +0000
Message-ID: <108984.c1250186556@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1250186556
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I managed to get the idea I proposed in https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1250066968 working.  Specifically, I created a repository that lets you bootstrap a Linux guest of the same architecture on a macOS host, relying on a pre-seeded cache instead of a separate Linux builder (similar to https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1234408582):

https://github.com/Gabriella439/macos-builder

You can then use that Linux guest to build and run additional NixOS VMs on macOS.

As far as I can tell, the only remaining improvements I can think of are:

- cache.nixos.org should probably host those cached build products instead of using my own cache so that there's a better chain of trust

- Maybe we should wait until https://github.com/utmapp/UTM/issues/2353 is closed before marking this done?

  I'm not sure if this should be a blocker, though, because the work-around (hard-coding a public DNS server) is pretty easy

Other than that, I don't see any work remaining here.
