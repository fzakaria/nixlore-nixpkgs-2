From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtw89 kernel module broken on current default kernel 5.15
Date: Thu, 30 Jun 2022 10:03:41 +0000
Message-ID: <177844.c1171020537@nixpkgs.nixlore.dev>
In-Reply-To: <177844@nixpkgs.nixlore.dev>
References: <177844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177844#issuecomment-1171020537
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GlassGhost That is correct, but the current default Kernel is 5.15 (which is also LTS).
On Kernel 5.16+ you only need `hardware.firmware = [ pkgs.rtw89-firmware ];` which works (i created a [PR in nixos-hardware](https://github.com/NixOS/nixos-hardware/pull/430/files)  to circumvent the broken kernel module by using the latest kernel).

It's just that the Kernel module does not work anymore. Even if the default kernel is bumped to 5.16+ this will persist for anyone manually setting an older kernel and including the module.
