From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certstrap: use buildGoModule
Date: Sun, 12 Jun 2022 16:21:03 +0000
Message-ID: <177407.rc895202895@nixpkgs.nixlore.dev>
In-Reply-To: <177407.rc895187040@nixpkgs.nixlore.dev>
References: <177407@nixpkgs.nixlore.dev> <177407.rc895187040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177407#discussion_r895202895
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/certstrap/default.nix b/pkgs/tools/security/certstrap/default.nix
> @@ -1,21 +1,33 @@
> [...]
>      owner = "square";
>      repo = "certstrap";
>      rev = "v${version}";
> -    sha256 = "1ymchnn7c9g3pq7rw4lrwsd6z3wfjx90g7qgrw6r5hssl77mnscj";
> +    sha256 = "sha256-kmlbz6Faw5INzw+fB1KXjo9vmuaZEp4PvuMldqyFrPo=";
>    };
>  
> +  vendorSha256 = null;

It's `null` because the version 1.2.0 has a [vendor](https://github.com/square/certstrap/tree/v1.2.0/vendor) directory. Although, we must start to specify `vendorSha256` manually starting the next release because, apparently, that directory got [removed](https://github.com/square/certstrap/commit/92cd0f3331e27f68f04dd6d561f223f773ef8c89) from the master branch.
