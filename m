From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 12:01:52 +0000
Message-ID: <258571.c1742888803@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1742888803
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testers: you will need to set my branch as your `nixpkgs` source, because `nixos-rebuild` will exec the `nixos-rebuild` from your nixpkgs configuration instead of using the original script.

To check if everything is working, running a `sudo nixos-rebuild switch` and checking `journalctl -u nixos-rebuild-switch-to-configuration` should be sufficient. Also `nixos-rebuild switch --target-host <remote-host>` for the remote configuration switch case.
