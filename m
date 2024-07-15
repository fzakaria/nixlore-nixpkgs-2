From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glorytun: init at 0.3.4
Date: Mon, 15 Jul 2024 20:05:11 +0000
Message-ID: <153356.rc1678329942@nixpkgs.nixlore.dev>
In-Reply-To: <153356.rc1588826692@nixpkgs.nixlore.dev>
References: <153356@nixpkgs.nixlore.dev> <153356.rc1588826692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153356#discussion_r1678329942
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/glorytun/default.nix b/pkgs/tools/networking/glorytun/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "glorytun";
> +  version = "0.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "angt";
> +    repo = pname;
> +    rev = "v${version}";

no, we should never use `finalAttrs.pname` in a url

```suggestion
    repo = "glorytun";
    rev = "v${version}";
```

would suffice
