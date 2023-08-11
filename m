From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Fri, 11 Aug 2023 08:10:24 +0000
Message-ID: <243088.rc1291033398@nixpkgs.nixlore.dev>
In-Reply-To: <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1291033398
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -122,19 +129,29 @@ mkDerivation {
> [...]
> +
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    for program in $out/libexec/*; do
> +      wrapQtApp "$program"
> +    done
> +
> +    for program in $out/bin/*; do

Should we just add it to PATH for all the binaries? This will simplify the package quite a bit and have no real cost as the reference is there already.
