From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Tue, 24 Jan 2023 23:08:14 +0000
Message-ID: <199551.c1402807280@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1402807280
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround that works for my testing on a VM (using raid->crypt->ext4, based on https://github.com/NixOS/nixpkgs/commit/a14d1a2e7e8c19087897bc646a37f50096b736b1 -- this is the `git bisect` blamed commit, according to #196800) is adding `boot.initrd.preLVMCommands = "udevadm trigger --settle";` to my configuration.
