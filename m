From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 12:34:46 +0000
Message-ID: <161812.rc814732519@nixpkgs.nixlore.dev>
In-Reply-To: <161812.patch.f3005fd118dd@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.patch.f3005fd118dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r814732519
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -207,6 +210,21 @@ stdenv.mkDerivation {
>    passthru = {
>      inherit boehmgc;
>  
> +    tests = lib.optionalAttrs enableStatic {

you could alternatively use `allowedReferences = []` https://nixos.org/manual/nix/stable/expressions/advanced-attributes.html
