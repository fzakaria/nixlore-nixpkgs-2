From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libreoffice: xdg-open-brief.patch not needed for 7.2
Date: Thu, 19 Aug 2021 15:59:33 +0000
Message-ID: <134776.rc692265870@nixpkgs.nixlore.dev>
In-Reply-To: <134776.rc692010172@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev> <134776.rc692010172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776#discussion_r692265870
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -63,8 +63,6 @@ in (mkDrv rec {
>      "-fno-visibility-inlines-hidden" # https://bugs.documentfoundation.org/show_bug.cgi?id=78174#c10
>    ];
>  
> -  patches = [ ./xdg-open-brief.patch ];

Preferably just together with the switch…

Or maybe apply this with fresh also getting the patches, and leave a comment to drop the patches for 7.2 if you want to maximise the chances of success.

On the other hand, the patch won't apply to 7.2 anyway, so it's hard to miss (`substituteInPlace` can be missed, though)
