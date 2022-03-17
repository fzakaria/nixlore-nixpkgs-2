From: "jpathy" <jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.greTunnels: support ip6gre*
Date: Thu, 17 Mar 2022 12:37:12 +0000
Message-ID: <164367.rc829069949@nixpkgs.nixlore.dev>
In-Reply-To: <164367.rc828472199@nixpkgs.nixlore.dev>
References: <164367@nixpkgs.nixlore.dev> <164367.rc828472199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164367#discussion_r829069949
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1058,10 +1064,12 @@ in
> [...]
> -            type = with types; enum [ "tun" "tap" ];
> +            type = with types; enum [ "tun" "tap" "tun6" "tap6" ];
>              default = "tap";
>              example = "tap";
> -            apply = v: if v == "tun" then "gre" else "gretap";
> +            apply = v: if stringLength v == 3
> +              then (if v == "tun" then "gre" else "gretap")
> +              else (if v == "tun6" then "ip6gre" else "ip6gretap");

I have locally tested the new test and applied your suggestion.
