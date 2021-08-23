From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: allow users to change configuration via /etc
Date: Mon, 23 Aug 2021 12:10:56 +0000
Message-ID: <134123.rc693914438@nixpkgs.nixlore.dev>
In-Reply-To: <134123.rc693359796@nixpkgs.nixlore.dev>
References: <134123@nixpkgs.nixlore.dev> <134123.rc693359796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134123#discussion_r693914438
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -46,6 +46,10 @@ stdenv.mkDerivation rec {
>      "--enable-external-ell"
>    ];
>  
> +  installFlags = [
> +    "SYSCONFDIR=${placeholder "out"}/etc"
> +  ];
> +
>    postInstall = ''

Sorry, it should be lowercase `sysconfig` for Autotools, fixed in e69ba1da47292ed38ebf2183b9f1b1511f259d2d
