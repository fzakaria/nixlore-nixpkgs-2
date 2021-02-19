From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd: revisit default enabled KexAlgorithms, MACs, Ciphers, and hostkeyalgorithms
Date: Fri, 19 Feb 2021 22:30:19 +0000
Message-ID: <113729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113729
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While looking at https://github.com/SchoofsKelvin/vscode-sshfs/issues/240, I started looking into NixOS's `sshd` settings. (The summary:
* a VS Code extension had to disable `diffie-hellman-group-exchange` due to some electron bug
* the SSH lib used in nodejs has a list of key exchanges that it will try by default
* after disabling `diffie-hellman-group-exchange`, **there was no intersection between the nodejs ssh client's default key exchange options and the server's allowances (aka NixOS sshd's default allowances)**.

It looks like, based on the comments in the sshd module, that maybe some of these defaults are based on articles that are quite old (5+ years) at this point.

Further, when I google for some of these things, I get newer articles that make me think some newer options for these settings might be safe to enable.

resources:
* https://farrokhi.net/posts/2020/05/securing-sshd-configuration/
* https://www.ssh.com/ssh/sshd_config/
* https://www.ssh.com/manuals/server-zos-admin/65/ConfiguringPublicKeyAlgorithms.html
* https://cryptsus.com/blog/how-to-secure-your-ssh-server-with-public-key-elliptic-curve-ed25519-crypto.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113729
