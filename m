From: "Waelwindows" <Waelwindows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Support building `syncthingtray` on Darwin
Date: Sat, 15 Apr 2023 13:33:10 +0000
Message-ID: <226213.rc1167543588@nixpkgs.nixlore.dev>
In-Reply-To: <226213.rc1167342219@nixpkgs.nixlore.dev>
References: <226213@nixpkgs.nixlore.dev> <226213.rc1167342219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226213#discussion_r1167543588
X-GitHub-Login: Waelwindows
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

Seems like upstream [is aware of the dependency](https://github.com/Martchus/cpp-utilities/issues/4), at least on Darwin
