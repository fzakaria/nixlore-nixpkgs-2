From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Sun, 01 Jan 2023 21:41:26 +0000
Message-ID: <207969.r1233459614@nixpkgs.nixlore.dev>
In-Reply-To: <207969@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#pullrequestreview-1233459614
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you move the guard to variables and also add conditions `cfg.package.withTpm2Tss && cfg.package.withCryptsetup`? If `systemd` for initrd is built without cryptsetup or TPM2 support, the module is also unnecessary. So does `withFIDO2` and `libfido2`.

This part also need a clean up to lower the condition granularity.
https://github.com/NixOS/nixpkgs/blob/8a7499d659107387703f9090d672e1e997b311d9/nixos/modules/system/boot/systemd/initrd.nix#L412-L423
