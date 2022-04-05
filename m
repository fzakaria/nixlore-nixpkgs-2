From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 15:56:06 +0000
Message-ID: <152273.rc842975326@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842572161@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842572161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r842975326
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -166,16 +169,31 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      description = "Sound editor with graphical UI";
> -    homepage = "https://www.audacityteam.org/";
> -    license = licenses.gpl2Plus;
> +    homepage = "https://www.audacityteam.org";
> +    changelog = "https://github.com/audacity/audacity/releases";
> +    license = with licenses; [ gpl2Plus gpl3 cc-by-30 ];

Yeah, I've never heard of people licensing the binaries differently. It looks like if you build it with `VST3` support the binaries must be GPLv3

This nuance is impossible to show with `license = ...` so maybe we add a comment.

---

Also it mentions that the about page lists the license as GPLV3. Maybe double check if that's accurate for builds with VST3 vs without VTS3
