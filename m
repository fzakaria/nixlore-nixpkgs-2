From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: allow users to change configuration via /etc
Date: Mon, 16 Aug 2021 22:10:34 +0000
Message-ID: <134123.rc689893201@nixpkgs.nixlore.dev>
In-Reply-To: <134123.rc689055202@nixpkgs.nixlore.dev>
References: <134123@nixpkgs.nixlore.dev> <134123.rc689055202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134123#discussion_r689893201
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
>      ./0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
>    ];
>  
> +  postPatch = "substituteInPlace Makefile.am --replace 'dist_conf_DATA += plugins/phonesim.conf' ''";

Yes, that is the point. Autotools will still use the `configureFlags` for hardcoding the path where it is looking but for the installation step, it will be overridden with the path from `installFlags`.
