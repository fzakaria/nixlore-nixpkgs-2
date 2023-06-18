From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 22:19:52 +0000
Message-ID: <238459.rc1233395164@nixpkgs.nixlore.dev>
In-Reply-To: <238459.rc1233366892@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev> <238459.rc1233366892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#discussion_r1233395164
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -97,7 +97,6 @@ in
>    };
>  
>    config = mkIf (cfg.provider != "libc") {
> -    boot.kernel.sysctl."vm.max_map_count" = mkIf (cfg.provider == "graphene-hardened") (mkDefault 1048576);

No because integers are **reconciled** for equality of values to the best of my knowledge, but also, this is why I started "did you need to remove this for reconcilation?" :p
