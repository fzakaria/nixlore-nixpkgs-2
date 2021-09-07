From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Tue, 07 Sep 2021 13:24:09 +0000
Message-ID: <136777.rc703506748@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r703506748
X-GitHub-Login: sternenseemann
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

A bit surprised that nothing here uses `install(1)`, but eh.
