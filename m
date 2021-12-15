From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhttpmock: fix cross compilation
Date: Wed, 15 Dec 2021 22:31:45 +0000
Message-ID: <150833.rc770088896@nixpkgs.nixlore.dev>
In-Reply-To: <150833.patch.f017ea339c93@nixpkgs.nixlore.dev>
References: <150833@nixpkgs.nixlore.dev> <150833.patch.f017ea339c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150833#discussion_r770088896
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/uhttpmock/default.nix b/pkgs/development/libraries/uhttpmock/default.nix
> @@ -11,10 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0kkf670abkq5ikm3mqls475lydfsd9by1kv5im4k757xrl1br1d4";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ autoconf gtk-doc automake libtool glib libsoup gobject-introspection ];
> +  depsBuildBuild = [ gobject-introspection ];

I don't think introspection belongs in depsBuildBuild, rather it belongs in nativeBuildInputs (with possibly pkg-config in depsBuildBuild).
