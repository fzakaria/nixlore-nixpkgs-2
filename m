From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: better compatibility with entreprise WiFi networks
Date: Thu, 30 Mar 2023 22:15:09 +0000
Message-ID: <219390.c1491035562@nixpkgs.nixlore.dev>
In-Reply-To: <219390@nixpkgs.nixlore.dev>
References: <219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219390#issuecomment-1491035562
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're like me and can't be bothered with political issues with lowering security requirements, here's a copy/paste solution for you:
> 
> ```
>   nixpkgs.overlays = [
>     ( self: super: {
>       # Fix eduroam
>       wpa_supplicant = super.wpa_supplicant.overrideAttrs (old: {
>         patches = (old.patches or []) ++ [
>           (super.fetchpatch {
>             url = "https://raw.githubusercontent.com/NixOS/nixpkgs/8ac0502e07fc51cc6a39fb9c984feb500c0fd273/pkgs/os-specific/linux/wpa_supplicant/0002-Lower_security_level_for_tls_1.patch";
>             sha256 = "sha256-ESL7OZhVZz+YhDqZSQzRyh8ZX9RmZi2EO8o7aLRODHY=";
>           })
>         ];
>       });
>     })
>   ];
> ```
> 
> Credit goes to Zahrun and the debian maintainers ofc.

Just to be clear, the patch that you mention and that is part of this pr "OpenSSL: Drop security level to 0 with OpenSSL 3.0 when using TLS 1.0/1.1" is from wpa_supplicant main dev Jouni Malinen, and is [already merged in main branch](https://w1.fi/cgit/hostap/commit/?id=bc99366f9b960150aa2e369048bbc2218c1d414e) of wpa_supplicant. As such, it will anyway be applied in next release of wpa_supplicant. You can also apply the patch [directly from there](https://w1.fi/cgit/hostap/patch/?id=bc99366f9b960150aa2e369048bbc2218c1d414e).

PS: I updated the pr to reflect this better and fetch the patch directly from upstream
