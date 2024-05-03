From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glorytun: init at 0.3.4
Date: Fri, 03 May 2024 07:18:37 +0000
Message-ID: <153356.rc1588826692@nixpkgs.nixlore.dev>
In-Reply-To: <153356.patch.99a048102041@nixpkgs.nixlore.dev>
References: <153356@nixpkgs.nixlore.dev> <153356.patch.99a048102041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153356#discussion_r1588826692
X-GitHub-Login: getchoo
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

```suggestion
    repo = finalAttrs.pname;
    rev = "v${finalAttrs.version}";
```
