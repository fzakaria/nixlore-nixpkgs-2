From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdevd: init at 0.1.3.0
Date: Sun, 11 Apr 2021 09:33:25 +0000
Message-ID: <119093.rc611159561@nixpkgs.nixlore.dev>
In-Reply-To: <119093.patch.aff9de6c3a78@nixpkgs.nixlore.dev>
References: <119093@nixpkgs.nixlore.dev> <119093.patch.aff9de6c3a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119093#discussion_r611159561
X-GitHub-Login: sternenseemann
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

I'm a bit confused what happens to mdevd's libraries. Currently the `out` output comes out empty although by default it should install at least a static library, right? I'm guessing `out` is where you intended libraries to go.

Also currently `nix-support` ends up in `dev` instead of `out` which is a bit weird.
