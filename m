From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Thu, 06 Oct 2022 04:50:35 +0000
Message-ID: <193929.c1269308522@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1269308522
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did. However, this advice has very little to do with ZFS or NixOS installation. It is always a good idea to wipe all signatures from drives/partitions *before* partitioning/formatting them. Many tools that try to be smart tend to get confused if a block device has conflicting signatures.
In general, before partitioning I tend to use `blkdiscard` on whole device if it supports TRIM (if it's SSD), or at least `wipefs` if it doesn't (for HDD), or preferably send erase request to the drive via `smartctl` or `hdparm` if I have some hours to spare.

I think it's a good idea to mention this in the installation doc, just like other common pitfalls that are already mentioned there.
