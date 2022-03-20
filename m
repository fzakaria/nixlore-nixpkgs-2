From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add mastodon test
Date: Sun, 20 Mar 2022 18:22:47 +0000
Message-ID: <164715.rc830655037@nixpkgs.nixlore.dev>
In-Reply-To: <164715.patch.43ede7e794f1@nixpkgs.nixlore.dev>
References: <164715@nixpkgs.nixlore.dev> <164715.patch.43ede7e794f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164715#discussion_r830655037
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon.nix b/nixos/tests/web-apps/mastodon.nix
> @@ -0,0 +1,173 @@
> [...]
> +    echo insecure-intermediate-password > $out/intermediate-password-file
> +    ${pkgs.step-cli}/bin/step certificate create "Example Root CA" $out/root_ca.crt $out/root_ca.key --password-file=$out/root-password-file --profile root-ca
> +    ${pkgs.step-cli}/bin/step certificate create "Example Intermediate CA 1" $out/intermediate_ca.crt $out/intermediate_ca.key --password-file=$out/intermediate-password-file --ca-password-file=$out/root-password-file --profile intermediate-ca --ca $out/root_ca.crt --ca-key $out/root_ca.key
> +  '';
> +in
> +{
> +  name = "mastodon";
> +  meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];

Could you add myself to that list? I'd gladly help with it.
Also feel free to add yourself as maintainer to the mastodon module and package!
