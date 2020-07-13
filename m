From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Mon, 13 Jul 2020 16:07:54 +0000
Message-ID: <93006.c657649583@nixpkgs.nixlore.dev>
In-Reply-To: <93006@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#issuecomment-657649583
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, a `udev` output might make sense, but do we then also want a `lib.getUdev` with fallback logic via `lib`, `out` and the default output?

Also, the same might apply for  `systemd.tmpfiles.packages` and `lib.getTmpfiles` (once added) - maybe it's easier to put everything in $lib.

`systemd.packages` (and which outputs systemd units are picked from) also is somewhat inconsistent with what we plan here - any thoughts?
