From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Thu, 17 Aug 2023 23:27:49 +0000
Message-ID: <249836.c1683107835@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1683107835
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a recent phenomenon I've experienced a few times, on bcachefs.
I'm not entirely sure why this happens, but since Linux 6.4.8 I believe, I haven't had this issue.
There are two reasons why this could happen AFAIK:
1. Something is messed up between the linux kernel and stage-1.
2. udev needs to have all the devices loaded before trying to mount multiple.

That's the best I have ATM.

Current nix-info for reference:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.10, NixOS, 23.05 (Stoat), 23.05.20230815.6bd56dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(mado): `"nixos-23.05, nixos-unstable"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
