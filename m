From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide sshd hardening profile/settings
Date: Fri, 08 Mar 2024 06:09:35 +0000
Message-ID: <193407.c1985095706@nixpkgs.nixlore.dev>
In-Reply-To: <193407@nixpkgs.nixlore.dev>
References: <193407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193407#issuecomment-1985095706
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the standard hardening recommendations will be a bit hard for nixos-out-of-the-box. One example: we can't default to `PermitRootLogin no` unless we have some non-root regular user configured. (An assertion could help here, but we can only do that if `mutableUsers=false;` , I suppose).

That said, maybe we can get some easy wins for cloud images, or on the headless profile? Might it be safe to set `services.openssh.settings.KbdInteractiveAuthentication = false;` as part of the headless profile? For cloud (at least for EC2, which is the cloud I know best), you have to try hard to get a machine without an SSH key configured; could we set `services.openssh.settings.PasswordAuthentication = false;` in `nixos/modules/virtualisation/amazon-image.nix`? (And possibly `openstack-config.nix` too?)

Changes to how the cloud images work have shown up in NixOS release notes, so we could apply the new defaults only to 24.05 and later.
