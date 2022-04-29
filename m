From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnuradio3_8.pkgs.osmosdr: reduce closure size in total by ~300MB
Date: Fri, 29 Apr 2022 08:32:20 +0000
Message-ID: <170811.rc861575744@nixpkgs.nixlore.dev>
In-Reply-To: <170811.patch.a85cabe828d0@nixpkgs.nixlore.dev>
References: <170811@nixpkgs.nixlore.dev> <170811.patch.a85cabe828d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170811#discussion_r861575744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -39,6 +39,8 @@ in mkDerivation {
>    inherit version src;
>    disabledForGRafter = "3.9";
>  
> +  outputs = [ "out" "dev" ];

With this, I'm not sure it won't break the setups of some of our `gnuradio/wrapper.nix` users..
