From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openwebrx: add more codecs
Date: Mon, 04 Jul 2022 11:14:19 +0000
Message-ID: <180039.rc912898953@nixpkgs.nixlore.dev>
In-Reply-To: <180039.patch.9d51787b536d@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev> <180039.patch.9d51787b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039#discussion_r912898953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/codec2/default.nix b/pkgs/development/libraries/codec2/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # Install a binary that is used by openwebrx
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    install -m 0755 src/freedv_rx $out/bin/

```suggestion
    install -Dm0755 src/freedv_rx $out/bin/
```
