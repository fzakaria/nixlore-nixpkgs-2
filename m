From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-fmt: 0.9.0 -> 1.0.0
Date: Mon, 17 Aug 2020 09:13:21 +0000
Message-ID: <95659.rc471346980@nixpkgs.nixlore.dev>
In-Reply-To: <95659.patch.f85c04ab5587@nixpkgs.nixlore.dev>
References: <95659@nixpkgs.nixlore.dev> <95659.patch.f85c04ab5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95659#discussion_r471346980
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-fmt/default.nix b/pkgs/tools/nix/nixpkgs-fmt/default.nix
> @@ -1,16 +1,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1kkw87c63nx5pqsxcwn6iw27k02j9ls21zyhb5dvf0zaqd9sz7ad";
> +    sha256 = "sha256-rO30/B+mH/ZOEH8IF2fF4uHK7XQqyR4zIDueHnmNMHA=";
>    };
>  
> -  cargoSha256 = "1wybvm9qckx9cd656gx9zrbszmaj66ihh2kk6qqdb6maixcq5k0x";
> +  cargoSha256 = "sha256-fP/8yDg+W7hiWGucbRr338y9PEDTb2bdq71JKE6M8OM=";

I believe from reading https://github.com/NixOS/nixpkgs/pull/89308 that sri and base64 hashes are fine, it just that the fetcher function needs to support it, and fetchgit doesn't yet https://github.com/NixOS/nixpkgs/pull/79987. (though this is going to use fetchzip/fetchurl under the hood which does). So can you please use `hash` instead of `sha256`?

Though for `cargoSha256` there isn't a `cargoHash`, so I think it would make sense for this to just be base64 encoded. (not sri)
