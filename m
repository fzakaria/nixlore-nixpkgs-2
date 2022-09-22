From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Thu, 22 Sep 2022 18:37:16 +0000
Message-ID: <189676.c1255406767@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1255406767
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the comments about security in the patch file, my only concern is the [initrd size increase](https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1237463367). It's a substantial increase, whereas we've been able to keep a ~10M minimal size for a long time now. It's not *that* big, but it's certainly a fairly unprecedented increase. It makes me wonder if we need a `boot.initrd.systemd.features` option to allow configuring systemd features like `withCryptsetup` so different initrd modules can specify their systemd needs separately and so we can disable the crypto features unless they're used in the initrd luks module.
