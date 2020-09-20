From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Sun, 20 Sep 2020 13:01:40 +0000
Message-ID: <97661.rc491689528@nixpkgs.nixlore.dev>
In-Reply-To: <97661.rc491572799@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.rc491572799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r491689528
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade/default.nix b/pkgs/development/libraries/opencascade/default.nix
> @@ -33,6 +44,10 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/tpaviot/oce/commit/3b44656e93270d782009b06ec4be84d2a13f8126.patch";
>        sha256 = "1ccakkcwy5g0184m23x0mnh22i0lk45xm8kgiv5z3pl7nh35dh8k";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/tpaviot/oce/commit/cf50d078cd5fac03a48fd204938bd240930a08dc.patch";
> +      sha256 = "1szrh4ai9dfkwhk425glyz4brrfhw1vg06jcsnmq18fgmih6x6kj";

Ah, I understand. So, because I executed `nix-prefetch-url` it didn't clean up the patch and showed me the "wrong" hash, but I was able to install it because during install the prefetched patch got used (i.e. ´fetchpatch` never ran for this patch).

That's funky … and unexpected.
