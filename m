From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Mon, 22 Nov 2021 01:13:45 +0000
Message-ID: <145506.c974985012@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974985012
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a data point, I ran the following tests on my Rock64 v3 (4GB RAM):

- ``sudo memtester 2G`` (three runs) and
- ``while true; do nixos-rebuild dry-build; done`` in parallel

I ran it with both proprietary RAM training (uboot 2021.04 from NixOS 21.05) and upstream RAM training (uboot 2021.10 from this PR). No errors / crashes occurred. I ran it on NixOS 21.05 with kernel 5.10.79 though.

I have two v3 boards (4GB and 1GB). @mirrexagon: are both of your boards v2? On the pine64 forum [1], [2] some people say that on the v2 version RAM instabilities are a known hardware issue.

[1] https://forum.pine64.org/showthread.php?tid=11209
[2] https://forum.pine64.org/showthread.php?tid=14343
