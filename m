From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] pdns-recursor: apply CVE-2022-27227 patch
Date: Mon, 28 Mar 2022 14:04:01 +0000
Message-ID: <166077.rc836467987@nixpkgs.nixlore.dev>
In-Reply-To: <166077.rc836456245@nixpkgs.nixlore.dev>
References: <166077@nixpkgs.nixlore.dev> <166077.rc836456245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166077#discussion_r836467987
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
> @@ -12,6 +13,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1avvs1wpck0rahx80xnnaw94hdrfbhi1jdvgg1zpac26mzab4kdd";
>    };
>  
> +  patches = [
> +    # Patch for CVE-2022-27227
> +    (fetchpatch {

I guess so, I'm just used to `fetchpatch` for any kind of patches.
Thankfully the hash didn't change so I don't have to re-run the tests.
