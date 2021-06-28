From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Mon, 28 Jun 2021 14:07:27 +0000
Message-ID: <126688.rc659819588@nixpkgs.nixlore.dev>
In-Reply-To: <126688.rc657777772@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev> <126688.rc657777772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#discussion_r659819588
X-GitHub-Login: Binary-Eater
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

I'll update it to `lgpl2Plus`.

>The FSF uses the approach of asking people to release programs under “GNU GPL version N or any later version.” This >licensing is compatible with version N, and also with N+1 (because it offers version N+1 as an option). When you combine >code under “GPL 3 or later” with code under “GPL 2 or later”, the license of the combination is their intersection, which is >“GPL 3 or later”

https://www.gnu.org/licenses/license-compatibility.html

I managed to miss reading this clause in the `COPYING` file of the project.

https://gitlab.freedesktop.org/polkit/polkit/-/blob/025f9a6ba374c77c67f104ed5a4c04a057cc8084/COPYING#L392-403
