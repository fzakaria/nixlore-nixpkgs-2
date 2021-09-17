From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Fri, 17 Sep 2021 21:57:05 +0000
Message-ID: <136777.rc711371798@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711371798
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -31,93 +22,160 @@ stdenv.mkDerivation rec {
> [...]
> +      --ca_unpacked_output unbundled \
> +      --p11kit_output ca-bundle.trust.p11-kit
>    '';
> 
>    installPhase = ''
> -    mkdir -pv $out/etc/ssl/certs
> -    cp -v ca-bundle.crt $out/etc/ssl/certs
> +    install -D ca-bundle.crt $out/etc/ssl/certs/ca-bundle.crt

```suggestion
    install -D ca-bundle.crt -t $out/etc/ssl/certs
```
