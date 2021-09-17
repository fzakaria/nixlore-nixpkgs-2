From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Fri, 17 Sep 2021 21:10:21 +0000
Message-ID: <136777.rc711352906@nixpkgs.nixlore.dev>
In-Reply-To: <136777.rc703506748@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.rc703506748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711352906
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -1,123 +1,211 @@
> [...]
> +      --ca_bundle_input extra-certificates-bundle.crt ${lib.concatStringsSep " " extraCertificateFiles} \
> +      --blocklist blocklist.txt \
> +      --ca_bundle_output ca-bundle.crt \
> +      --ca_unpacked_output unbundled \
> +      --p11kit_output ca-bundle.trust.p11-kit
>    '';
> 
>    installPhase = ''

Now it does. Much nicer! :P
