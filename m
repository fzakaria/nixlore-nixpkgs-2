From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: ensure temporary directories are cleaned up
Date: Thu, 20 May 2021 14:08:09 +0000
Message-ID: <123748.rc636140427@nixpkgs.nixlore.dev>
In-Reply-To: <123748.patch.7b4845412184@nixpkgs.nixlore.dev>
References: <123748@nixpkgs.nixlore.dev> <123748.patch.7b4845412184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123748#discussion_r636140427
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
>      ./0001-add-post-extract-hook.patch
>      ./0002-binaries-with-env-shebang.patch
>      ./0003-gem-install-default-to-user.patch
> +    # Ensure tmp directory are not left behind
> +    # https://github.com/rubygems/rubygems/pull/4610
> +    (fetchpatch {
> +      url = "https://github.com/rubygems/rubygems/pull/4610/commits/71057bb881f00cec983d3a42b07655834301f73e.patch";

Please use the commit url
```suggestion
      url = "https://github.com/rubygems/rubygems/commit/71057bb881f00cec983d3a42b07655834301f73e.patch";
```
