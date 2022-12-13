From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reg: Fix aarch64-darwin build
Date: Tue, 13 Dec 2022 20:09:20 +0000
Message-ID: <205948.rc1047683233@nixpkgs.nixlore.dev>
In-Reply-To: <205948.patch.2c78bbbbb45e@nixpkgs.nixlore.dev>
References: <205948@nixpkgs.nixlore.dev> <205948.patch.2c78bbbbb45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205948#discussion_r1047683233
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/reg/default.nix b/pkgs/tools/virtualization/reg/default.nix
> @@ -14,6 +16,14 @@ buildGoModule rec {
>      sha256 = "1jlza1czfssssi3y9zi6kr8k9msfa7vp215ibhwbz4h97av5xw5m";
>    };
>  
> +  patches = lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [

Let's apply the patch unconditionally, since that will be the case if the PR is merged.
