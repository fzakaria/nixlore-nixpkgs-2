From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: init at 3.1.3.925
Date: Tue, 23 Feb 2021 22:46:34 +0000
Message-ID: <114162.rc581445434@nixpkgs.nixlore.dev>
In-Reply-To: <114162.patch.128a37174f80@nixpkgs.nixlore.dev>
References: <114162@nixpkgs.nixlore.dev> <114162.patch.128a37174f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114162#discussion_r581445434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, lib
> +, makeWrapper, dpkg, fetchurl, autoPatchelfHook
> +, curl, kerberos, lttng-ust, libpulseaudio, gtk3, openssl_1_1, icu, webkitgtk, librsvg, gdk-pixbuf, libsoup, glib-networking
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "aws-workspaces";
> +  version = "3.1.0.813";

```suggestion
  version = "3.1.0.813";

  src = fetchurl {
    # ref https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/bionic/main/binary-amd64/Packages
    url = "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/bionic/main/binary-amd64/workspacesclient_${version}_amd64.deb";
    sha256 = "39ef7117f835fd58e578a4a374f6c2bad18588a36a91d94f3b41c49e947260ff";
  };
```
