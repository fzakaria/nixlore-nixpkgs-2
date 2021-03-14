From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 14 Mar 2021 02:59:11 +0000
Message-ID: <114879.rc593832616@nixpkgs.nixlore.dev>
In-Reply-To: <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.patch.d3d57b16d4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r593832616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -62,17 +68,12 @@ stdenv.mkDerivation rec {
>      xvfb_run
>    ];
>  
> -  mesonFlags = [
> -    # docs fail to build
> -    # https://source.puri.sm/Librem5/calls/issues/99
> -    "-Dgtk_doc=false"

Actually, I left the `false` here even thought it is the default value so that we remember to enable it once the issue is fixed. Which seems to be the case now.

Would need to add `"devdoc"` to `outputs` attribute. And `gtk-doc` and `docbook-xsl-nons` and one of `docbook_xml_dtd_XY` (where `XY` is e.g. `43`, based on the docbook warnings in the build log) to `nativeBuildInputs`.
