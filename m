From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Sat, 06 Sep 2025 09:48:37 +0000
Message-ID: <200864.c3261715809@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-3261715809
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ramblurr  you can basically follow the instructions of https://wiki.nixos.org/wiki/Storage_optimization#Moving_the_store

When changing the config you can also use the `boot` option instead `switch` or `test`, which makes the option just active with the next boot.

So for you setup i would do the following:
* create a new dataset with the corresponding options you like to set
* mount it somewhere 
* sync current /nix/store like described in the wiki
* change config 
* apply it with nixos-rebuild boot option
* reboot


If its not working you can boot into previous generation (it should mount the old store path again).
So depending on your config you want to make sure that at least one older bootable generation is available, otherwise your fallback will need a live system. 


I hope that helps in solving the issue for you.
