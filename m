From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Tue, 15 Nov 2022 15:06:52 +0000
Message-ID: <200914.rc1022909286@nixpkgs.nixlore.dev>
In-Reply-To: <200914.rc1022825362@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.rc1022825362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1022909286
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -226,6 +215,6 @@ in stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ AndersonTorres fpletz globin ma27 tadeokondrak ];
> -    platforms = platforms.darwin ++ platforms.linux;
> +    platforms = platforms.unix;

AFAICT, it's unnecessary though? WAF is still supported by upstream and meson was only just added in this release. Why do we need to switch *right now*?

Proper swift support for Darwin seems to be a prerequisite for MPV via meson and that is coming soon. Chances are it's being worked on as we speak.

We can delay the switch to meson until a later date. Remaining on WAF isn't the right way in the long run but we don't need to rush switching to meson either.
