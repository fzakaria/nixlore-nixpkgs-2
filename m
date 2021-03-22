From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: Add CoreFoundation to buildInputs
Date: Mon, 22 Mar 2021 16:10:21 +0000
Message-ID: <98379.rc598864798@nixpkgs.nixlore.dev>
In-Reply-To: <98379.rc598778440@nixpkgs.nixlore.dev>
References: <98379@nixpkgs.nixlore.dev> <98379.rc598778440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98379#discussion_r598864798
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      expat
> -  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;
> +  ] ++ lib.optional stdenv.isDarwin CoreFoundation;

Oh, ok, that make sense, since the other stdenv.lib got probably fixed there.
