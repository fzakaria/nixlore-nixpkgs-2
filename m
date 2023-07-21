From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS flake config won't build because of missing attribute
Date: Fri, 21 Jul 2023 07:37:27 +0000
Message-ID: <244556.c1645123112@nixpkgs.nixlore.dev>
In-Reply-To: <244556@nixpkgs.nixlore.dev>
References: <244556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244556#issuecomment-1645123112
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to use `linuxPackages_cachyos` rather than `linux_cachyos`. The latter only refers to the kernel, not the package-set _for_ a linux kernel (including kernel modules etc).

Anyways, overriding kernelPackages in nixpkgs works fine, so if something else breaks with that, it's most likely an issue with nyx.
