From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: split debuginfod into its own output
Date: Mon, 05 Jun 2023 16:07:59 +0000
Message-ID: <235618.rc1218291846@nixpkgs.nixlore.dev>
In-Reply-To: <235618.patch.d7ccc25142f6@nixpkgs.nixlore.dev>
References: <235618@nixpkgs.nixlore.dev> <235618.patch.d7ccc25142f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235618#discussion_r1218291846
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -41,14 +41,16 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs tests/*.sh
> +  '' + lib.optionalString enableDebuginfod ''

Any chance you could add a comment around here why this is desired? (Bonus points for adding it to the commit message, but IMHO a note around here is much more useful / important.)
