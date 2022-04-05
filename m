From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 15:49:23 +0000
Message-ID: <152273.rc842963253@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842572161@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842572161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r842963253
X-GitHub-Login: yuuyins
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

@06kellyjac there they seem to say their binaries are gpl3? but this derivation builds its own binaries from source code. For GPLv3 in https://github.com/audacity/audacity/blob/master/LICENSE.txt they don't specify if only or plus, so it seems safer to just gpl3.
