From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add service to propagate status of activationScripts
Date: Sat, 28 Nov 2026 01:01:26 +0000
Message-ID: <208942.r6094790494@nixpkgs.nixlore.dev>
In-Reply-To: <208942@nixpkgs.nixlore.dev>
References: <208942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208942#pullrequestreview-6094790494
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- With systemd stage 1, activation scripts still run (`initrd-nixos-activation`); only `system.nixos-init` replaces them, and the new guard covers that (the unit isn't defined there).
- x86_64-linux VM, cherry-picked onto master: a failing snippet leaves the unit failed at boot; after switching to a good config it's inactive and `systemctl --failed` is empty.

Reviewed-by: randomizedcoder <randomizedcoder@users.noreply.github.com>
