From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: gate darwin workarounds behind stdenv.isDarwin to make life on linux easier
Date: Wed, 20 Apr 2022 17:44:05 +0000
Message-ID: <169331.rc854398127@nixpkgs.nixlore.dev>
In-Reply-To: <169331.rc853974709@nixpkgs.nixlore.dev>
References: <169331@nixpkgs.nixlore.dev> <169331.rc853974709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169331#discussion_r854398127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -136,6 +131,12 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.hostPlatform.isWindows [
>        "--disable-shared"
>        "--enable-static"
> +    ] ++ lib.optionals stdenv.isDarwin [

isDarwin is an alias to hostPlatform.isDarwin https://github.com/nix-community/home-manager/blob/master/tests/default.nix#L35-L36
