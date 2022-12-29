From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: init at 2.0.3-543
Date: Thu, 29 Dec 2022 14:37:08 +0000
Message-ID: <208086.rc1058987856@nixpkgs.nixlore.dev>
In-Reply-To: <208086.patch.354f6e9b7c4d@nixpkgs.nixlore.dev>
References: <208086@nixpkgs.nixlore.dev> <208086.patch.354f6e9b7c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208086#discussion_r1058987856
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    aarch64-linux = fetchurl {
> +      url = "https://dldir1.qq.com/qqfile/qq/QQNT/50eed662/QQ-v${version}_arm64.deb";
> +      sha256 = "sha256-01ZpcoSDc5b0MCKAMq16N4cXzbouHNckOGsv+Z4et7w=";
> +    };
> +  };
> +  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +in
> +stdenv.mkDerivation rec {

I have a feel this rec is not needed. After all, the variables used below were defined in the let above.
```suggestion
stdenv.mkDerivation {
```
