From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Sun, 20 Sep 2020 14:29:52 +0000
Message-ID: <97661.rc491696982@nixpkgs.nixlore.dev>
In-Reply-To: <97661.rc491572799@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.rc491572799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r491696982
X-GitHub-Login: gebner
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

I think the most common way for `fetchpatch` is to build using a wrong hash and look at the error message.  There's even a canonical wrong hash: `lib.fakeSha256`

With `src` attributes, you can usually do `nix-prefetch-url -A opencascade.src`
