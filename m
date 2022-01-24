From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Mon, 24 Jan 2022 13:50:18 +0000
Message-ID: <126769.c1020121046@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-1020121046
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > system.nixos.versionSuffix and system.nixos.revision are now also set in the VM configs, not only in the top-level config.
> 
> What does this mean exactly? That any commit to Nixpkgs will trigger a rebuild of all VM tests? That would be very bad.

It would, so they don't. Also they already would have because that code has been around for a while.

These defs are only used in `nixos-rebuild build-vm`. The VM tests don't use this code _and_ they already contain one or two `mkForce`s for variables that aren't nearly as problematic. Don't worry :)
