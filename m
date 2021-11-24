From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Wed, 24 Nov 2021 22:54:33 +0000
Message-ID: <145610.rc756467593@nixpkgs.nixlore.dev>
In-Reply-To: <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r756467593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4360,10 +4360,19 @@ with pkgs;
> [...]
> +  curlHTTP3 = curl.override ({
> +    openssl = quictls;
> +    http3Support = true;
> +  });
> +
>    curl = curlMinimal.override ({
>      idnSupport = true;
> +    zstdSupport = true;

Can you check if this breaks stdenv?
