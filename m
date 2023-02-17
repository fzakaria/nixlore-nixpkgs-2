From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsndfile: enable MP3 support, fix sndfile-play, 1.1.0 -> 1.2.0
Date: Fri, 17 Feb 2023 17:11:12 +0000
Message-ID: <216507.rc1110096226@nixpkgs.nixlore.dev>
In-Reply-To: <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
References: <216507@nixpkgs.nixlore.dev> <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216507#discussion_r1110096226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -48,16 +51,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  preFixup = lib.optionalString withConplay ''
> +  preFixup = lib.optionalString (!libOnly && withConplay) ''
>      patchShebangs $conplay/bin/conplay
>    '';
>  
> -  postFixup = lib.optionalString withConplay ''
> +  postFixup = lib.optionalString (!libOnly && withConplay) ''

How about adding an assert that con play can and should only be build when not only the library is build? This should avoid some of the changes.
