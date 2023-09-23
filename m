From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Sat, 23 Sep 2023 12:34:03 +0000
Message-ID: <256638.rc1334996647@nixpkgs.nixlore.dev>
In-Reply-To: <256638.rc1334164609@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.rc1334164609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334996647
X-GitHub-Login: RaitoBezarius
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

IMHO, this is a blocker because I already have patches on the top of systemd and this will make things much more complicated for developers like me who works on systemd.

We should find a way to put those patches inside the default util-linuxMinimal.
