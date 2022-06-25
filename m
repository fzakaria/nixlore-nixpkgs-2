From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trillian-im: init at 6.3.0.1
Date: Sat, 25 Jun 2022 18:31:53 +0000
Message-ID: <178514.rc906711855@nixpkgs.nixlore.dev>
In-Reply-To: <178514.patch.0efd060f08c3@nixpkgs.nixlore.dev>
References: <178514@nixpkgs.nixlore.dev> <178514.patch.0efd060f08c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178514#discussion_r906711855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/trillian-im/default.nix b/pkgs/applications/networking/instant-messengers/trillian-im/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://www.trillian.im/get/linux/6.3/trillian_${version}_amd64.deb";
> +        sha256 = "42e3466ee236ac2644907059f0961eba3a6ed6b6156afb2c57f54ebe6065ac6f";
> +      }
> +    else
> +      throw "Trillian for Linux is not supported on ${stdenv.hostPlatform.system}";

I don't think we need this. platform is set accordingly and this is only required when using attrs because otherwise we get eval errors on other platforms.
