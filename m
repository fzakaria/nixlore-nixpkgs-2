From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfrankenstein: init at 0.9.1
Date: Thu, 09 Jun 2022 14:13:39 +0000
Message-ID: <177031.rc893559114@nixpkgs.nixlore.dev>
In-Reply-To: <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
References: <177031@nixpkgs.nixlore.dev> <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177031#discussion_r893559114
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pdfrankenstein/default.nix b/pkgs/applications/office/pdfrankenstein/default.nix
> @@ -0,0 +1,45 @@
> +{ buildGo118Module, fetchFromGitHub, lib, pkg-config, makeWrapper, gdk-pixbuf, inkscape, poppler_utils, qpdf, gtk3, glib }:
> +
> +buildGo118Module rec {

It is better to use buildGomodule and then overwrite the version in pkgs/top-level/all-packages.nix.
That way when the default version gets updated (to 118, or further) it's more easily replaced
