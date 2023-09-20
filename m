From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Wed, 20 Sep 2023 09:24:13 +0000
Message-ID: <255854.rc1331340791@nixpkgs.nixlore.dev>
In-Reply-To: <255854.patch.9a7569ceb49e@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev> <255854.patch.9a7569ceb49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#discussion_r1331340791
X-GitHub-Login: alyssais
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

It's possible to use case-sensitive filesystems on Darwin, and case-insensitive filesystems on Linux, so this isn't quite right.  Since the files aren't actually needed, the right thing to do would be to remove one of them in `postFetch`, which is run before the hash is generated.  (Or even better, point this out to upstream and ask "wtf?".)
