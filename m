From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Mon, 12 Apr 2021 09:05:12 +0000
Message-ID: <118685.rc611453553@nixpkgs.nixlore.dev>
In-Reply-To: <118685.rc611275664@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.rc611275664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r611453553
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  cargoSha256 = "0gfpv3rqmr18lbja1hl1iipn20fnnxslcwr3l2yb2k06sp19pcz9";
> +
> +  nativeBuildInputs = [ cmake perl pkg-config ]
> +    # Provides the mig command used by the krb5-src build script
> +    ++ lib.optional stdenv.isDarwin bootstrap_cmds;
> +
> +  buildInputs = [ openssl ]

Yes, it's required for building the rust openssl rust crate. The build fails with this message otherwise (sorry for the screenshot, I'm building in VM with no clipboard support):

[![https://imgur.com/GGRz6Mo.png](https://imgur.com/GGRz6Mo.png)](https://imgur.com/GGRz6Mo.png)
