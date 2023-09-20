From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Wed, 20 Sep 2023 09:49:11 +0000
Message-ID: <255854.rc1331372097@nixpkgs.nixlore.dev>
In-Reply-To: <255854.rc1331340791@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev> <255854.rc1331340791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#discussion_r1331372097
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cntb/package.nix b/pkgs/by-name/cn/cntb/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "contabo";
> +    repo = "cntb";
> +    rev = "v${version}";
> +    hash =
> +      if stdenv.isDarwin
> +      then "sha256-cUEzX10E1fBC66sAYoATY1q9+I/U+t0Tyi3HfmwQzJ4="
> +      else "sha256-MB5rxZCQtq2xaiTC6dGDwdt9VKxpWwBlI9EI91fes/4=";

I just created an issue upstream: https://github.com/contabo/cntb/issues/34

> Since the files aren't actually needed, the right thing to do would be to remove one of them in postFetch

I ended up removing the entire `docs` folder, it seems to work, let's see if ofborg correctly builds it on darwin using the same hash.

Another advantage of this approach is that @r-ryantm should be able to send PRs, I don't think it would have been with `if` expression.
