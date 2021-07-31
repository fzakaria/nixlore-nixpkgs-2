From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: add desktop file
Date: Sat, 31 Jul 2021 07:06:12 +0000
Message-ID: <131413.rc680320937@nixpkgs.nixlore.dev>
In-Reply-To: <131413.rc679093260@nixpkgs.nixlore.dev>
References: <131413@nixpkgs.nixlore.dev> <131413.rc679093260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131413#discussion_r680320937
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation (rec {
>      sha256 = "sha256-42hmdMwOYSWGiDCmhuqtpCWtvtyD2l+kA/bhHD/Qh5Y=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper ] ++ (lib.lists.optional enableX11 copyDesktopItems);

I've amended the commit, and I'll keep it in mind for the future.
