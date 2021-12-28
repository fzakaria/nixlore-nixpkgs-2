From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcoap: 4.2.1 -> 4.3.0
Date: Tue, 28 Dec 2021 12:38:36 +0000
Message-ID: <152325.rc775888560@nixpkgs.nixlore.dev>
In-Reply-To: <152325.rc775493633@nixpkgs.nixlore.dev>
References: <152325@nixpkgs.nixlore.dev> <152325.rc775493633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152325#discussion_r775888560
X-GitHub-Login: kmein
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

Good catch! Thank you.
