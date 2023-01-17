From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Tue, 17 Jan 2023 01:36:06 +0000
Message-ID: <211151.c1384730230@nixpkgs.nixlore.dev>
In-Reply-To: <211151@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#issuecomment-1384730230
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You had the wrong job, the actual test has definitely been [failing for a while](https://hydra.nixos.org/build/205381115).

Root cause appears to be that systemd-boot and/or our update script started printing `updating systemd-boot from 000.0-1-notnixos to` while the test script is expecting `updating systemd-boot from (000.0-1-notnixos) to`.

There are also other deficiencies including disk space errors on aarch64-linux and some reproducibility problems. Might try to revamp this into a systemd-boot refresh PR. But I still stand by it as it is now.
