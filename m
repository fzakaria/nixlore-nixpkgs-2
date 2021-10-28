From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: unstable-2021-09-01 -> 7.2.2
Date: Thu, 28 Oct 2021 17:16:31 +0000
Message-ID: <143413.rc738598190@nixpkgs.nixlore.dev>
In-Reply-To: <143413.patch.941a8dbf0b48@nixpkgs.nixlore.dev>
References: <143413@nixpkgs.nixlore.dev> <143413.patch.941a8dbf0b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143413#discussion_r738598190
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -139,6 +145,8 @@ stdenv.mkDerivation rec {
>        --development \
>        --composition /dev/null \
>        --output ${toString ./node-packages.nix}
> +
> +    sed -i "s/version = \".*\";$/version = \"$VERSION\";/" pkgs/tools/audio/botamusique/default.nix

Not a fan of this regex. Aren't there any better solutions?
