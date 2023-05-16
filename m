From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: resolve swapfile issue !232229
Date: Tue, 16 May 2023 14:56:53 +0000
Message-ID: <232243.c1549839445@nixpkgs.nixlore.dev>
In-Reply-To: <232243@nixpkgs.nixlore.dev>
References: <232243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232243#issuecomment-1549839445
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added checks to the `swap-file-btrfs` test which verifies the service that creates the swap file (if it doesn't already exist) did not fail to start.

After the first commit, this test now fails on with:

    Exception: command `systemctl is-failed --quiet mkswap-var-swapfile.service` unexpectedly succeeded

With both commits, this test passes.
