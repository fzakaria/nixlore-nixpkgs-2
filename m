From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openwebrx: add more codecs
Date: Wed, 06 Jul 2022 23:02:53 +0000
Message-ID: <180039.rc915319070@nixpkgs.nixlore.dev>
In-Reply-To: <180039.patch.9d51787b536d@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev> <180039.patch.9d51787b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039#discussion_r915319070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/codec2/default.nix b/pkgs/development/libraries/codec2/default.nix
> @@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # Install a binary that is used by openwebrx
> +  postInstall = ''
> +    install -Dm0755 src/freedv_rx $out/bin/

```suggestion
    install -Dm0755 src/freedv_rx -t $out/bin/
```
