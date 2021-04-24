From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:27:25 +0000
Message-ID: <119719.rc619717524@nixpkgs.nixlore.dev>
In-Reply-To: <119719.r644070811@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.r644070811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619717524
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ccnet/default.nix b/pkgs/tools/networking/ccnet/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1zhin6iccy251ciqsk82ly25hg10iahc8jf6z50nkfsxa016ccqn";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config which autoreconfHook vala python3 libsearpc ];
> +  propagatedBuildInputs = [ libsearpc libzdb libuuid libevent sqlite openssl ];
> +
> +  configureFlags = [ "--enable-server" ];

May I ask why you're still packaging ccnet server? All relevant functionality has been incorporated into seafile-server since the 8.x release.
