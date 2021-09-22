From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 22 Sep 2021 20:57:19 +0000
Message-ID: <138343.rc714305689@nixpkgs.nixlore.dev>
In-Reply-To: <138343.rc713751596@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.rc713751596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r714305689
X-GitHub-Login: SuperSandro2000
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

> Won't it be fine if we assume that if the system isn't Linux, it is Darwin?

No, we can't assume that but there are more elegant solutions than this if else chain. Also an unsupported platform should throw.
