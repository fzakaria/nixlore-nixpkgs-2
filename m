From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanup2
Date: Fri, 12 Nov 2021 20:58:06 +0000
Message-ID: <145410.rc748581615@nixpkgs.nixlore.dev>
In-Reply-To: <145410.rc746969274@nixpkgs.nixlore.dev>
References: <145410@nixpkgs.nixlore.dev> <145410.rc746969274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145410#discussion_r748581615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/2.x.nix b/pkgs/tools/networking/easyrsa/2.x.nix
> @@ -22,7 +32,7 @@ stdenv.mkDerivation {
>      for prog in $(find "$out/share/easy-rsa" -executable -type f); do
>        makeWrapper "$prog" "$out/bin/$(basename $prog)" \
>          --set EASY_RSA "$out/share/easy-rsa" \
> -        --set OPENSSL "${openssl.bin}/bin/openssl" \
> +        --set OPENSSL "${lib.getLib openssl}/bin/openssl" \

Thanks, you are right
