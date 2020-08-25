From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos boot extra-utils: ensure we use working lvm2
Date: Tue, 25 Aug 2020 19:40:33 +0000
Message-ID: <96290.c680231101@nixpkgs.nixlore.dev>
In-Reply-To: <96290@nixpkgs.nixlore.dev>
References: <96290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96290#issuecomment-680231101
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lvm2` provides `libdevmapper`, which is used to build `cyptsetup` (and systemd uses libcryptsetup for its cryptsetup support).
We finally build a `lvm2` with udev support (which is used in the normal system).
Also, see the commit message in https://github.com/NixOS/nixpkgs/commit/72c8ed038946850d345db13f30e259a368d7c3c5.

For initrd, it probably doesn't matter much which lvm2 we use, as systemd isn't available there.
