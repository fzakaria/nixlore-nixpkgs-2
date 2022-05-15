From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Sun, 15 May 2022 13:16:21 +0000
Message-ID: <173142.rc873168354@nixpkgs.nixlore.dev>
In-Reply-To: <173142.patch.d42fd31f1837@nixpkgs.nixlore.dev>
References: <173142@nixpkgs.nixlore.dev> <173142.patch.d42fd31f1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173142#discussion_r873168354
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -20,9 +44,19 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [
> +    iproute2
> +    lzo
> +    openssl
> +    zlib
> +  ];
>  
>    enableParallelBuilding = true;

checkPhase and installPhase should have the pre* and post hooks called. Also unsure if the installPhase shouldn't just be postInstall.
