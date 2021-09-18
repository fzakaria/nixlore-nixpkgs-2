From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sat, 18 Sep 2021 08:06:51 +0000
Message-ID: <136777.rc711543479@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711543479
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -31,93 +22,160 @@ stdenv.mkDerivation rec {
> [...]
> +    ${lib.concatStringsSep "\n" blacklist}
>      EOF
> 
> -    # copy from the store, otherwise python will scan it for imports
> -    cat "${certdata2pem}" > certdata2pem.py
> +    cat << EOF > extra-certificates-bundle.crt
> +    ${lib.concatStringsSep "\n\n" extraCertificateStrings}
> +    EOF

Same as above.
