From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Tue, 28 Sep 2021 14:50:32 +0000
Message-ID: <107323.c929304951@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-929304951
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does NixOps work in this regard?

NixOps offers some units some services so users can wait for the key files to be installed. I believe these could be better implemented as path units. That leaves the options open with regards to when the secrets are installed. NixOps installs them on `nixops deploy` and `nixops send-keys`. By default it does not provide them on startup (reboot). I'm fairly confident that NixOps rollbacks are broken wrt keys. Security may or may not be a good excuse for that.

> how a nixos-rebuild switch would work.

Currently it's
 1. `nix-build` or `nix-copy-closure`
 2. `nix-env --set` (update the system profile symlink)
 3. `$toplevel/bin/switch-to-configuration` (ie the activation scripts)

This could become
 1. `nix-build` or `nix-copy-closure`
 1. read system profile symlink to get generation number `$i`
 1. copy secrets to `/root/nixos-secrets/$[i+1]`
 1. `nix-env --set`
 1. $toplevel/bin/switch-to-configuration $[i+1]
    1. install secrets
    2. remove old secrets (if any need to)
    3. remove `/root/nixos-secrets/*` entries that don't have a corresponding generation anymore

Open question: can we increment the generation number without updating toplevel; when only the secrets change? As a workaround we could hash the secrets and put them in toplevel, but this isn't great because then it can't be built without access to secrets anymore.
