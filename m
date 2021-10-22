From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 22 Oct 2021 20:00:18 +0000
Message-ID: <93659.c949924086@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-949924086
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Fix `config.security.gnupg.agent.sendKeys`: the absence of the secret key on the target's keyring was not detected properly.
- [X] Add `$TARGET` environment variable to override temporarily the SSH target (eg. when there is no hostname configured for the target, it's convenient to just use something like `TARGET=root@192.168.0.42 nix -L run .#target.sendkeys`).
- [X] Add a no-op `default` to `config.security.gnupg.agent.sendKeys`, useful in case there is no secret configured for a particular host, but the script is being called systematically for all hosts.
