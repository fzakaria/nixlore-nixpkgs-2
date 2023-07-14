From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant mount a ntfs drive in thunar with boot.supportedFileSystems = ["nfts"]; enabled
Date: Fri, 14 Jul 2023 10:26:24 +0000
Message-ID: <243234.c1635653531@nixpkgs.nixlore.dev>
In-Reply-To: <243234@nixpkgs.nixlore.dev>
References: <243234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243234#issuecomment-1635653531
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some random things and thoughts:

- Linux has a ntfs3 driver built-in since 5.15.
  - Note that, for mounting with GUIs like Thunar, the newest version of udisks (2.10.0) is required.
  - Have you tried without `boot.supportedFileSystems = ["ntfs"];`? (The only thing it does is adding `ntfs-3g`, a user space driver)
- When mounting from the terminal, is it mounted with `ntfs` (the old kernel driver, read-only), `ntfs3` (the new kernel driver), or `ntfs-3g` (the userspace driver)?
