From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreman: 0.3.11 -> 0.3.13
Date: Tue, 26 Jul 2022 18:58:48 +0000
Message-ID: <182954.rc930315784@nixpkgs.nixlore.dev>
In-Reply-To: <182954.patch.21f4acbacecb@nixpkgs.nixlore.dev>
References: <182954@nixpkgs.nixlore.dev> <182954.patch.21f4acbacecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182954#discussion_r930315784
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/goreman/default.nix b/pkgs/tools/system/goreman/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -  ];
> +  vendorSha256 = "sha256-BWfhvJ6kPz3X3TpHNvRIBgfUAQJB2f/lngRvHq91uyw=";
>  
> -  vendorSha256 = "sha256-87aHBRWm5Odv6LeshZty5N31sC+vdSwGlTYhk3BZkPo=";
> +  ldflags = [ "-s" "-w" ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = goreman;

I think I would `let goreman = buildGomodule ...` instead of relying on knowing to what key in all-packages.nix this package has been bound to.
