From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trillian-im: init at 6.3.0.1
Date: Sat, 25 Jun 2022 20:59:17 +0000
Message-ID: <178514.rc906723619@nixpkgs.nixlore.dev>
In-Reply-To: <178514.rc906711855@nixpkgs.nixlore.dev>
References: <178514@nixpkgs.nixlore.dev> <178514.rc906711855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178514#discussion_r906723619
X-GitHub-Login: Majiir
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

Thanks - I removed the check.
