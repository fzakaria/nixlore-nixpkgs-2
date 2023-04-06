From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.13.7 -> 0.13.8
Date: Thu, 06 Apr 2023 15:19:17 +0000
Message-ID: <224998.rc1159947031@nixpkgs.nixlore.dev>
In-Reply-To: <224998.patch.44ce62dbd4a1@nixpkgs.nixlore.dev>
References: <224998@nixpkgs.nixlore.dev> <224998.patch.44ce62dbd4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224998#discussion_r1159947031
X-GitHub-Login: 06kellyjac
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

```suggestion
  env.ZSTD_SYS_USE_PKG_CONFIG = true;
```

I think these get prefixed now?

Also if this could be moved up towards `buildInputs` that'd be great IMO
