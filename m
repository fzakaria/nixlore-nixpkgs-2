From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: Enable support for darwin
Date: Thu, 07 Sep 2023 19:48:00 +0000
Message-ID: <252897.rc1319051072@nixpkgs.nixlore.dev>
In-Reply-To: <252897.patch.cabb92314a61@nixpkgs.nixlore.dev>
References: <252897@nixpkgs.nixlore.dev> <252897.patch.cabb92314a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252897#discussion_r1319051072
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
> @@ -17,6 +17,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://homebank.free.fr/";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ pSub ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

 Wouldn't it make more sense to have it 

`platforms = [ linux darwin ]`

(untested)

if it's really running on all macOS devices
