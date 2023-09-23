From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Sat, 23 Sep 2023 06:58:37 +0000
Message-ID: <256638.rc1334933815@nixpkgs.nixlore.dev>
In-Reply-To: <256638.rc1334926288@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.rc1334926288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334933815
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29014,7 +29014,11 @@ with pkgs;
>      withNetworkd = true;
>      withLibidn2 = true;
>    };
> -
> +  # remove when util-linux 2.39.3 comes out
> +  systemdBcachefs = systemd.override {

@Mic92 Yeah, I just did a quick and dirty change until the main util-linux gets a patch. I was considering moving tools in to by-name.
