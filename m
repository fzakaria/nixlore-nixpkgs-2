From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Tue, 29 Mar 2022 09:22:15 +0000
Message-ID: <166010.c1081635562@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1081635562
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also tested a bit on Linux:

* libsodium is also replaced by botan2.
* The yubikey libs are no longer required, as they have been replaced by libusb1 and pcsclite (at least on Linux).
* quazip has been [replaced](https://github.com/keepassxreboot/keepassxc/commit/12990e59ada1628a3a491afef045902ef254e38f) by minizip and WITH_XC_KEESHARE_SECURE is no longer a flag, but will be autodetected by the presence of minizip.
* WITH_XC_TOUCHID has been [removed](https://github.com/keepassxreboot/keepassxc/commit/4f0710350fb53c25db6824f96961d8d17a29347c)
* glibcLocales and libgpg-error are [not listed as dependencies](https://github.com/keepassxreboot/keepassxc/blob/2.7.0/INSTALL.md#build-dependencies) and for me it compiles and runs without them.
