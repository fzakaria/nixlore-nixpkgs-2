From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Sun, 25 Oct 2020 01:05:53 +0000
Message-ID: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS has options that allow one to configure `gpg-agent` system-wide: `programs.gnupg.agent.*`. When `enable = true`, it creates a user service that starts `gpg-agent` and, additionally, when `enableSSHSupport = true` it adds shell initialisation code that exports `SSH_AUTH_SOCK` (this should be a user service too, so that it will work on Wayland, but that’s a separate story).

Anyway, I think it is expected that if both `enable` and `enableSSHSupport` are set to `true`, NixOS will setup `gpg-agent` to be used as an SSH agent.

However, Pantheon uses Gnome Keyring, which has an SSH component. This component, among other things, sets `SSH_AUTH_SOCK` to point to the Gnome Keyring’s socket, and this happens relatively late in the session initialisation process to take precedence over all other places where you could export this variable.

The solution that I discovered was to copy `pantheon-gnome-keyring-ssh.desktop` from one of Pantheon packages, add `Hidden=true` to the file, and put it in `$HOME/.config/autostart`, where it shadows the one installed in the system.

Would it make sense to teach the Pantheon NixOS module to delete this file if ssh support is enabled in the gpg agent?

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101616
