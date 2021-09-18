From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sat, 18 Sep 2021 08:01:48 +0000
Message-ID: <136777.rc711540923@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711540923
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -31,93 +22,160 @@ stdenv.mkDerivation rec {
> [...]
> +    # install p11-kit specific output to p11kit output
> +    install -D ca-bundle.trust.p11-kit $p11kit/etc/ssl/trust-source/ca-bundle.trust.p11-kit
> +
>      # install individual certs in unbundled output
> -    mkdir -pv $unbundled/etc/ssl/certs
> -    cp -v *.crt $unbundled/etc/ssl/certs
> -    rm $unbundled/etc/ssl/certs/ca-bundle.crt  # not wanted in unbundled
> +    install -D -t $unbundled/etc/ssl/certs unbundled/*.crt

```suggestion
    install -D -t "$unbundled/etc/ssl/certs" unbundled/*.crt
```
Even more quoting.
