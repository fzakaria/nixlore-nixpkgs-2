From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 23 Sep 2022 01:42:04 +0000
Message-ID: <182618.rc978206119@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r978206119
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -187,8 +183,18 @@ stdenv.mkDerivation rec {
> [...]
> +    };
> +
>      tests = {
>        installedTests = nixosTests.installed-tests.flatpak;
> +
> +      validate-icon = runCommand "test-icon-validation" { } ''
> +        ${finalAttrs.finalPackage}/libexec/flatpak-validate-icon --sandbox 512 512 ${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
> +        grep format=svg "$out"

This line requires [flatpak 1.14](https://github.com/NixOS/nixpkgs/pull/192174) to succeed.
