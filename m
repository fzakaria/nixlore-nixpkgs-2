From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 22 Sep 2023 10:33:56 +0000
Message-ID: <256638.rc1334202519@nixpkgs.nixlore.dev>
In-Reply-To: <256638.rc1334164609@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.rc1334164609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334202519
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29029,7 +29029,11 @@ with pkgs;
>      withNetworkd = true;
>      withLibidn2 = true;
>    };
> -
> +  # remove when util-linux 2.39.3 comes out
> +  systemdBcachefs = systemd.override {

@RaitoBezarius I tried applying the patches but it wouldn't compile, I opened a bug report to get a stable release with patches applied, there's about 5 or so patches in master.

systemd hardcodes the mount paths to `util-linuxMinimal` it took me ages to figure out why `systemd-remount-fs` service would fail but everything else wouldn't.  this is the solution to that.

I was trying to avoid using util-linux from master on non-bcachefs nixpkgs, if you can figure out how to get util-linux to compile with just the minimal set of patches we can go with that.
