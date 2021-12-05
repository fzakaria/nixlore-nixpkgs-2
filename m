From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Sun, 05 Dec 2021 07:20:17 +0000
Message-ID: <148672.rc762521291@nixpkgs.nixlore.dev>
In-Reply-To: <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev> <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#discussion_r762521291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
> @@ -23,14 +23,26 @@ in stdenv.mkDerivation {
> [...]
> +    # Required for linking downstream binaries.
> +    abseil-cpp openh264 usrsctp libevent libvpx
>    ];
>  
> -  meta.license = lib.licenses.bsd3;
> +  meta = with lib; {
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ ilya-fedin ];

Missing description and homepage.
