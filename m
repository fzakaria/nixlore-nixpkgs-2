From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrogen: 1.0.1 -> 1.0.2
Date: Wed, 21 Apr 2021 22:22:46 +0000
Message-ID: <119500.rc617930804@nixpkgs.nixlore.dev>
In-Reply-To: <119500.patch.acfb7cb31a9a@nixpkgs.nixlore.dev>
References: <119500@nixpkgs.nixlore.dev> <119500.patch.acfb7cb31a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119500#discussion_r617930804
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hydrogen/default.nix b/pkgs/applications/audio/hydrogen/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Advanced drum machine";
>      homepage = "http://www.hydrogen-music.org";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

Please do not just replace `gpl2` with `gpl2Only`: check whether the project is `gpl2Only` or `gpl2Plus`. All GPL-licensed files in Hydrogen are GPL 2 or later, [like this](https://github.com/hydrogen-music/hydrogen/blob/1.0.2/src/core/src/audio_engine.cpp#L10), therefore it is `gpl2Plus`.
