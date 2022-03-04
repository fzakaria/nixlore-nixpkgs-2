From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minimap2: enable aarch64 builds
Date: Fri, 04 Mar 2022 05:17:24 +0000
Message-ID: <161169.rc819271494@nixpkgs.nixlore.dev>
In-Reply-To: <161169.patch.03471f1df61f@nixpkgs.nixlore.dev>
References: <161169@nixpkgs.nixlore.dev> <161169.patch.03471f1df61f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161169#discussion_r819271494
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/minimap2/default.nix b/pkgs/applications/science/biology/minimap2/default.nix
> @@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ zlib ];
>  
> +  makeFlags = lib.optional stdenv.isAarch64 [ "arm_neon=1" "aarch64=1" ];

```suggestion
  makeFlags = lib.optionals stdenv.isAarch64 [ "arm_neon=1" "aarch64=1" ];
```
