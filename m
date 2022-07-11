From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta still fails to build (again, again) on kernel 5.18
Date: Mon, 11 Jul 2022 16:18:28 +0000
Message-ID: <177798.c1180609092@nixpkgs.nixlore.dev>
In-Reply-To: <177798@nixpkgs.nixlore.dev>
References: <177798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177798#issuecomment-1180609092
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in order to get my wifi up and running again, I ended up with `boot.kernelPackages = pkgs.linuxPackages;` instead of `pkgs.linuxPackages_latest` and using `boot.blacklistedKernelModules = [ "b43" "bcma" ];` in order to block these modules from loading. Because otherwise I had to unload those and then reload `wl` to get wifi going again. I have no idea why I now all of a sudden I had to do this blacklisting, but it is what it is...

p.s. I still can't build `broadcom_sta` with `pkgs.linuxPackages_latest`. However I am not using the unstable branch for my basic system config. So the reason might be hidden there, I haven't tested this.
