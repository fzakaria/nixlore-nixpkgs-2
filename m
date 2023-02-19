From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Use makefs and growfs for autoFormat and autoResize
Date: Sun, 19 Feb 2023 16:32:22 +0000
Message-ID: <217180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217180
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should use the upstream `systemd-makefs` and `systemd-growfs` support rather than our own custom units. I have a half-baked [commit here](https://github.com/ElvishJerricco/nixpkgs/commit/bb0cd5d48ae7f4feb85848d7c42aa42185306ae3) that does this, but it was never intended for human eyes so I'm not ready to open a PR for it :P

Main drawbacks are that we lose resizing for `f2fs` and `ext2`, and we lose the `formatOptions` option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217180
