From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdevd: init at 0.1.3.0
Date: Sun, 11 Apr 2021 10:12:48 +0000
Message-ID: <119093.rc611164321@nixpkgs.nixlore.dev>
In-Reply-To: <119093.rc611159561@nixpkgs.nixlore.dev>
References: <119093@nixpkgs.nixlore.dev> <119093.rc611159561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119093#discussion_r611164321
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdevd/default.nix b/pkgs/os-specific/linux/mdevd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "mdevd";
> +  version = "0.1.3.0";
> +  sha256 = "0spvw27xxd0m6j8bl8xysmgsx18fl769smr6dsh25s2d5h3sp2dy";
> +
> +  description = "mdev-compatible Linux hotplug manager daemon";
> +  platforms = lib.platforms.linux;
> +
> +  outputs = [ "bin" "out" "dev" "doc" ];

> I'm a bit confused what happens to mdevd's libraries. Currently the out output comes out empty although by default it should install at least a static library, right? I'm guessing out is where you intended libraries to go.

What libraries would you expect it to install?

mdevd's make install only wants to install /bin/mdevd, /bin/mdevd-coldplug, and /usr/include/mdevd/config.h.

The empty out output is a little strange but that seems to be how other skaware packages work -- for example it's the same in s6-rc.

> Also currently nix-support ends up in dev instead of out which is a bit weird.

This appears to be intentional:

https://github.com/NixOS/nixpkgs/blob/1421404d425ec3af31f9d3f53a69fd94b1b88657/pkgs/build-support/setup-hooks/multiple-outputs.sh#L167
