From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: remove build-time flags embedding into binary
Date: Mon, 19 Sep 2022 11:50:19 +0000
Message-ID: <191810.rc974159462@nixpkgs.nixlore.dev>
In-Reply-To: <191810.patch.02ba9a3d60c6@nixpkgs.nixlore.dev>
References: <191810@nixpkgs.nixlore.dev> <191810.patch.02ba9a3d60c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191810#discussion_r974159462
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroidrpg/default.nix b/pkgs/games/freedroidrpg/default.nix
> @@ -18,6 +18,8 @@ in stdenv.mkDerivation {
>        url = "https://gitlab.com/freedroid/freedroid-src/-/commit/e610d427374226b79da5258d979936459f30c761.patch";
>        sha256 = "1s7sw4dkc7b6i72j6x47driq6v0k3wss48l9ivd4fw40n3iaxjb1";
>      })
> +
> +    ./drop-build-deps.patch

Would be nice to add a short explanatory comment here so that maintainers do not have to open the file to find what it does. Something like “Do not embed build flags in the binary to reduce closure size.”
