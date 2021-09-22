From: "SubhrajyotiSen" <SubhrajyotiSen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 22 Sep 2021 09:15:29 +0000
Message-ID: <138343.rc713751596@nixpkgs.nixlore.dev>
In-Reply-To: <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r713751596
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,43 +1,100 @@
> [...]
> -  installPhase = ''
> -    mkdir -p $out
> -    rm "bin/"*.bat
> -    mv * $out
> +    src = let
> +      platform = if stdenv.isLinux then
> +        "linux"
> +      else if stdenv.isDarwin then

Won't it be fine if we assume that if the system isn't Linux, it is Darwin?
We can skip the empty `else` block that way. Similarly for other checks as well
