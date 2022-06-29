From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix build against xfsprogs 5.18.0
Date: Wed, 29 Jun 2022 17:08:55 +0000
Message-ID: <179549.rc910212399@nixpkgs.nixlore.dev>
In-Reply-To: <179549.rc909612847@nixpkgs.nixlore.dev>
References: <179549@nixpkgs.nixlore.dev> <179549.rc909612847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179549#discussion_r910212399
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsdump/default.nix b/pkgs/tools/filesystems/xfsdump/default.nix
> @@ -33,7 +33,9 @@ stdenv.mkDerivation rec {
>      ncurses
>    ];
>  
> -  patchPhase = ''
> +  patches = [ ./remove-dmapapi.patch ];

Thanks for the feedback, changes made.
