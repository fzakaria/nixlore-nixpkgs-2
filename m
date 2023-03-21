From: "thomasheartman" <thomasheartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Tue, 21 Mar 2023 16:31:41 +0000
Message-ID: <159964.c1478180810@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-1478180810
X-GitHub-Login: thomasheartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issues and think I've tried everything in this thread, but to no avail. I'm also using flakes.

@Vivien-lelouette's solution, specifically setting `systemd.services."user@1000".serviceConfig.LimitNOFILE` = "32768";` does something weird to my system though, preventing polybar from starting as well as emacs (which runs as a systemd service). There's probably more going wrong there too, but I've always just reverted it.

Is it broken and fixed over and over again, or is there something else conflicting with it, perhaps? 🤔 

System info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-rt3, NixOS, 23.05 (Stoat), 23.05.20230318.1603d11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
