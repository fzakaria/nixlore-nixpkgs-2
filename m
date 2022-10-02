From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Sun, 02 Oct 2022 14:44:13 +0000
Message-ID: <193600.c1264660179@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1264660179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-small` won't work as suggested in this PR, because some of the channel-critical tests won't evaluate:
```
in job ‘nixos.tests.installer.separateBoot.aarch64-linux’:
error: Non-EFI boot methods are only supported on i686 / x86_64

in job ‘nixos.tests.installer.lvm.aarch64-linux’:
error: Non-EFI boot methods are only supported on i686 / x86_64

in job ‘nixos.tests.installer.simple.aarch64-linux’:
error: Non-EFI boot methods are only supported on i686 / x86_64
```
