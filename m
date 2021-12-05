From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Sun, 05 Dec 2021 13:23:57 +0000
Message-ID: <143847.c986229849@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-986229849
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is machine dependent so there's an outside possibility your hardware isn't fixed by the change upstream. Please provide some more information @FlorianFranzen. Things that might help:
- what sort of machine is it (the original upstream bug only reported a few)
- `nixos version` (or various methods here https://discourse.nixos.org/t/how-to-see-what-commit-is-my-channel-on/4818/2 to double check what commit is actually being used for your local nix-channel)
- `bootctl --version` what version of systemd is currently running
- `bootctl --path=<boot path, probably /boot> --status` what version of systemd-boot is currently on disk

If nothing obvious pops out as a mistake you may need to follow the above comments to debug your machine more directly.
