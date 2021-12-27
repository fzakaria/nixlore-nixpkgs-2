From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcoap: 4.2.1 -> 4.3.0
Date: Mon, 27 Dec 2021 13:12:22 +0000
Message-ID: <152325.rc775493633@nixpkgs.nixlore.dev>
In-Reply-To: <152325.patch.9bc7b69bced1@nixpkgs.nixlore.dev>
References: <152325@nixpkgs.nixlore.dev> <152325.patch.9bc7b69bced1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152325#discussion_r775493633
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
> @@ -1,26 +1,29 @@
> [...]
>      which
>      libtool
>      pkg-config
> -  ];
> +  ] ++ lib.optional tls gnutls ++ lib.optionals docs [ doxygen asciidoc ] ;
>    preConfigure = "./autogen.sh";
>    configureFlags = [
>      "--disable-documentation"

Does it still build the documentation, if it finds the relevant software?
