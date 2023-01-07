From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Sat, 07 Jan 2023 13:45:33 +0000
Message-ID: <209128.rc1064005919@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1062435008@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1062435008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1064005919
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,34 +43,34 @@ in stdenv.mkDerivation rec {
>      then [ meson ninja pkg-config ]
>      else [ autoreconfHook gettext ];
>  
> -  outputs = [ "out" ] ++ lib.optional isFuse3 "common";
> +  outputs = [ "bin" "out" "dev" "man" ] ++ lib.optional isFuse3 "common";

Okay, it's actually not needed. I added reasoning in comments.
