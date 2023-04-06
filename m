From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.13.7 -> 0.13.8
Date: Thu, 06 Apr 2023 15:51:39 +0000
Message-ID: <224998.rc1159982240@nixpkgs.nixlore.dev>
In-Reply-To: <224998.rc1159947031@nixpkgs.nixlore.dev>
References: <224998@nixpkgs.nixlore.dev> <224998.rc1159947031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224998#discussion_r1159982240
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-deny/default.nix b/pkgs/development/tools/rust/cargo-deny/default.nix
> @@ -2,39 +2,47 @@
> [...]
> +  ];
>  
>    buildNoDefaultFeatures = true;
>  
>    # tests require internet access
>    doCheck = false;
>  
> +  ZSTD_SYS_USE_PKG_CONFIG = true;

I put it in a `env = { };` to make adding new env vars easier, I moved it up, but after `buildNoDefaultFeatures` since `buildNoDefaultFeatures` is closer to `buildFlags` IMO, which goes before `env` in [nixpkgs-hammering](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md), and it also affects `buildInputs`
