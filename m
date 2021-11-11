From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmedcon: 0.21.0 -> 0.21.2, fix meta.platforms
Date: Thu, 11 Nov 2021 16:56:07 +0000
Message-ID: <144751.rc747666549@nixpkgs.nixlore.dev>
In-Reply-To: <144751.rc743820885@nixpkgs.nixlore.dev>
References: <144751@nixpkgs.nixlore.dev> <144751.rc743820885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144751#discussion_r747666549
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://xmedcon.sourceforge.io/Main/HomePage";
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ arianvp flokli ];
> -    platforms = with platforms; [ darwin linux ];
> +    platforms = platforms.darwin ++ platforms.linux;

IMHO, `platforms.meta` is the field for maintainers to describe what platforms they intend to support, or where it has (once) worked.

If there's enough demand to start supporting another platform, I'm fairly confident there will be plenty of tooling to automatically update these fields to include the new architecture, and way more timeconsuming to bikeshed about this on every PR.
