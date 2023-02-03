From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ton: init at 2023.01
Date: Fri, 03 Feb 2023 06:19:41 +0000
Message-ID: <211294.rc1095394281@nixpkgs.nixlore.dev>
In-Reply-To: <211294.patch.56ef7f8e5f88@nixpkgs.nixlore.dev>
References: <211294@nixpkgs.nixlore.dev> <211294.patch.56ef7f8e5f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211294#discussion_r1095394281
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ton/default.nix b/pkgs/applications/blockchains/ton/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # do not set TON_ARCH or it will use wrong -mcpu/-march
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'set(TON_ARCH "native" CACHE STRING "Architecture, will be passed to -march=")' "" \
> +      --replace 'set(TON_ARCH "apple-m1")' ""
> +  '';

Isn't our cc-wrapper filter these flags out?
