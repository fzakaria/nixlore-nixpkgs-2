From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-openconnect: 1.2.8 -> 1.2.10
Date: Fri, 19 May 2023 02:25:28 +0000
Message-ID: <232649.rc1198483812@nixpkgs.nixlore.dev>
In-Reply-To: <232649.patch.7798b4b06e6f@nixpkgs.nixlore.dev>
References: <232649@nixpkgs.nixlore.dev> <232649.patch.7798b4b06e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232649#discussion_r1198483812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/openconnect/default.nix b/pkgs/tools/networking/networkmanager/openconnect/default.nix
> @@ -42,8 +42,9 @@ stdenv.mkDerivation rec {
>      libxml2
>      openconnect
>      networkmanager
> -  ] ++ lib.optionals withGnome [
>      gtk3
> +    webkitgtk # non-optional, requires gtk3

Hmm, looks like it is needed for SSO: https://gitlab.gnome.org/GNOME/NetworkManager-openconnect/-/commit/1e86b388f190e556aa9b934517b3a26cc64959d3

Also `webkitgtk_4_1` should probably be used.
