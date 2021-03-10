From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robo3t: 1.3.1 -> 1.4.3
Date: Wed, 10 Mar 2021 19:02:15 +0000
Message-ID: <115813.rc591791264@nixpkgs.nixlore.dev>
In-Reply-To: <115813.patch.a2fb209cc157@nixpkgs.nixlore.dev>
References: <115813@nixpkgs.nixlore.dev> <115813.patch.a2fb209cc157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115813#discussion_r591791264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/robo3t/default.nix b/pkgs/applications/misc/robo3t/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
>      fontconfig
>      freetype
>      libGL
> +    (curl.override {
> +      gnutlsSupport = true;
> +      sslSupport = false;
> +    })

Please move this into top level and override a curl that is inherited.
