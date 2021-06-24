From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Thu, 24 Jun 2021 09:18:36 +0000
Message-ID: <126688.rc657777772@nixpkgs.nixlore.dev>
In-Reply-To: <126688.patch.5aecb4202dd2@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev> <126688.patch.5aecb4202dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#discussion_r657777772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -110,18 +96,22 @@ stdenv.mkDerivation rec {
> [...]
> +    runHook postCheck
>    '';
>  
>    meta = with lib; {
>      homepage = "http://www.freedesktop.org/wiki/Software/polkit";
>      description = "A toolkit for defining and handling the policy that allows unprivileged processes to speak to privileged processes";
> -    license = licenses.gpl2;
> +    license = licenses.lgpl2Only;

According to https://gitlab.freedesktop.org/polkit/polkit/-/blob/025f9a6ba374c77c67f104ed5a4c04a057cc8084/meson.build#L4, it is lgpl2Plus.
