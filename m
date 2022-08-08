From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: fix initrd-fstab generation for bind mounts
Date: Mon, 08 Aug 2022 04:55:56 +0000
Message-ID: <185089.c1207664775@nixpkgs.nixlore.dev>
In-Reply-To: <185089@nixpkgs.nixlore.dev>
References: <185089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185089#issuecomment-1207664775
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Just curious: how does this fix compatibility with Impermanence? I ask since it doesn't make any of its bind mounts `neededForBoot`, so as long as you're not persisting any of [these paths](https://github.com/NixOS/nixpkgs/blob/f51f722597598eec959df03ea0ffe82444d6609f/nixos/lib/utils.nix#L13), it would work without this change. I assume you're persisting one of these paths (or setting the mounts manually to `neededForBoot` for whatever reason)?
