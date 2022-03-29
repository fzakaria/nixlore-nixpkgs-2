From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinegrow: bugfix for missing gsettings
Date: Tue, 29 Mar 2022 23:35:06 +0000
Message-ID: <166275.rc837991854@nixpkgs.nixlore.dev>
In-Reply-To: <166275.patch.58b6768280c5@nixpkgs.nixlore.dev>
References: <166275@nixpkgs.nixlore.dev> <166275.patch.58b6768280c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166275#discussion_r837991854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
>    wrapProgramFlags = [
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gcc-unwrapped.lib gtk3 udev ]}"
>      "--prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}"
> +    "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
> +    "--prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"

```suggestion
    "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
```
