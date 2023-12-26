From: "drzero42" <drzero42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect theme.txt location when setting GRUB theme
Date: Tue, 26 Dec 2023 11:20:58 +0000
Message-ID: <233865.c1869470707@nixpkgs.nixlore.dev>
In-Reply-To: <233865@nixpkgs.nixlore.dev>
References: <233865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233865#issuecomment-1869470707
X-GitHub-Login: drzero42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this problem and found that the problem is that `boot.loader.grub.theme` actually expects a path, not a package. If I set `boot.loader.grub.theme = "${pkgs.libsForQt5.breeze-grub}/grub/themes/breeze";` it works as expected.
I think the documentation should be updated to reflect this correctly as the example is misleading.
