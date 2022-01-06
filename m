From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Thu, 06 Jan 2022 13:13:48 +0000
Message-ID: <149532.c1006581768@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#issuecomment-1006581768
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that still doesn't completely fix the regressions caused by this PR on `nixosTests.installer.simple`, so channel blocking continues.  Some dependencies are now unreachable from within the installer tests, giving lines like:
```
machine # error: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch
```
