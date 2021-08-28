From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Sat, 28 Aug 2021 00:56:00 +0000
Message-ID: <135934.rc697780128@nixpkgs.nixlore.dev>
In-Reply-To: <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r697780128
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "prisma-engines";
> +    rev = version;
> +    sha256 = "sha256-i4r+TRC8454awbqe35Kg3M9xN2NnP8Sbd/dITtm9MDg=";
> +  };
> +
> +  cargoPatches = [
> +    # Use system openssl
> +    ./openssl.patch

I think you can get away with something like
```
  # Needed to get openssl-sys to use pkg-config.
  OPENSSL_NO_VENDOR = 1;
```
and not necessarily use a patch
