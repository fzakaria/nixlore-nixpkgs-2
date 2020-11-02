From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: Import a patch to fix an issue with Pidgin
Date: Mon, 02 Nov 2020 23:36:01 +0000
Message-ID: <102534.rc516333777@nixpkgs.nixlore.dev>
In-Reply-To: <102534.patch.85e1dad24430@nixpkgs.nixlore.dev>
References: <102534@nixpkgs.nixlore.dev> <102534.patch.85e1dad24430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102534#discussion_r516333777
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -27,6 +27,13 @@ in stdenv.mkDerivation rec {
>        url = "https://gitlab.gnome.org/GNOME/pango/commit/fe1ee773310bac83d8e5d3c062b13a51fb5fb4ad.patch";
>        sha256 = "1px66g31l2jx4baaqi4md59wlmvw0ywgspn6zr919fxl4h1kkh0h";
>      })
> +    # Fix issue with Pango which is breaking Pidgin
> +    # See https://gitlab.gnome.org/GNOME/pango/-/issues/490
> +    # Remove on next release.
> +    (pkgs.fetchpatch {

Won't build without this
```suggestion
    (fetchpatch {
```
