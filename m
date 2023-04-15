From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Support building `syncthingtray` on Darwin
Date: Sat, 15 Apr 2023 13:55:21 +0000
Message-ID: <226213.rc1167549009@nixpkgs.nixlore.dev>
In-Reply-To: <226213.rc1167342219@nixpkgs.nixlore.dev>
References: <226213@nixpkgs.nixlore.dev> <226213.rc1167342219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226213#discussion_r1167549009
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -18,19 +19,23 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>    nativeCheckInputs = [ cppunit ];
> +  buildInputs = [
> +    iconv # needed on Darwin

> Seems like upstream [is aware of the dependency](https://github.com/Martchus/cpp-utilities/issues/4), at least on Darwin

Thanks for the link, I'd put that link with an explanation as a comment to this buildInput, and add it only conditionally (`lib.optionals (stdenv.isDarwin)`).
