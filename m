From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Mon, 29 Aug 2022 07:17:04 +0000
Message-ID: <188774.rc956971807@nixpkgs.nixlore.dev>
In-Reply-To: <188774.rc956958986@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev> <188774.rc956958986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#discussion_r956971807
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -109,7 +109,7 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "zoom";
> -  inherit version;
> +  version = versions.${system} or throwSystem;

Besides the reason I wrote above, evaluating `versions.${system}` down here is more consistent with how `srcs.${system}` is also evaluated down here inside the mkDerivation call rather than up in the let bindings.
