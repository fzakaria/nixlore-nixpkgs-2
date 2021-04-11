From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 22:52:04 +0000
Message-ID: <119096.rc611257019@nixpkgs.nixlore.dev>
In-Reply-To: <119096.patch.77c103298c81@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.patch.77c103298c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611257019
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -57,16 +39,16 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -
>    buildInputs = [ check pam ];
>    nativeBuildInputs = [ autoreconfHook pkg-config flex ];
>  
> -  makeFlags = [ "setowner=" ];

I just removed the line `makeFlags = [ "setowner=" ];` because it seem to work without it. Is there any reason why it might be needed?

cc @abbradar who added it in https://github.com/NixOS/nixpkgs/commit/853018124668d83bc17815da52d0e68b1a163eb7

That's the last bit where i'm unsure, the rest of the PR seems good to me now.
