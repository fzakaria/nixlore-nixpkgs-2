From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Thu, 07 Oct 2021 20:41:15 +0000
Message-ID: <136777.rc724517979@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r724517979
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -31,93 +27,152 @@ stdenv.mkDerivation rec {
> [...]
> -      echo $cert | cut -d. -f1 | sed -e 's,_, ,g' >> ca-bundle.crt
> -      cat $cert >> ca-bundle.crt
> -      echo >> ca-bundle.crt
> -    done
> +    mkdir unbundled
> +    buildcatrust \
> +      --certdata_input certdata.txt \
> +      --ca_bundle_input "${extraCertificatesBundle}" ${lib.concatStringsSep " " extraCertificateFiles} \

```suggestion
      --ca_bundle_input "${extraCertificatesBundle}" ${lib.escapeShellArgs extraCertificateFiles} \
```
