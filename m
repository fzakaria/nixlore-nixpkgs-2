From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwd: declarative wireless networks
Date: Sat, 30 Jan 2021 03:56:16 +0000
Message-ID: <111252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111252
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

We should support declarative networks for `iwd`.

Copying and pasting this from Discourse: https://discourse.nixos.org/t/iwd-declarative-wifi-configs-networks-credentials/11267

The only things I see in nixpkgs right now are very wpa_supplicant centric.

To declare networks for iwd, it looks like one must calculate a PreSharedKey and provide it with the Passphrase in a ini file in /var/lib/iwd/[ssid].psk:

> sudo cat /var/lib/iwd/chimera-wifi.psk
[Security]
PreSharedKey=[hex str]
Passphrase=[my wifi password in plaintext]

Unfortunately:

* I don’t see anything about it reading from `/etc/iwd/*.psk`
* I’m not finding any sort of `PassphraseFile=` line that would tell `iwd` to read the password from a file, such as one placed by sops-nix. Maybe I’ll file a feature request on `iwd` after looking more.

Thoughts? Others interested? Would we just write a systemd oneshot service that symlinks the configs in `/var/lib/iwd` at boot? Patch iwd to look in /etc/iwd for networks?

Is it important that the PSK be re-used for a given device, or can the one-shot just generate the PSK from the passphrase on each boot?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111252
