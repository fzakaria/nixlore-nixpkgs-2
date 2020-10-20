From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Tue, 20 Oct 2020 16:36:31 +0000
Message-ID: <100143.rc508677151@nixpkgs.nixlore.dev>
In-Reply-To: <100143.rc503431476@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev> <100143.rc503431476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#discussion_r508677151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,97 +1,171 @@
> [...]
>  
>    postPatch = ''
>      substituteInPlace src/procmime.c \
>          --subst-var-by MIMEROOTDIR ${shared-mime-info}/share
>    '';
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig wrapGAppsHook python.pkgs.wrapPython ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig bison flex wrapGAppsHook python.pkgs.wrapPython ];

You can add it only if gtk3 is used.
