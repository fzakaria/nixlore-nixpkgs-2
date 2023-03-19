From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komikku: add infinitivewitch as maintainer
Date: Sun, 19 Mar 2023 11:11:37 +0000
Message-ID: <221923.rc1141334238@nixpkgs.nixlore.dev>
In-Reply-To: <221923.rc1141325277@nixpkgs.nixlore.dev>
References: <221923@nixpkgs.nixlore.dev> <221923.rc1141325277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221923#discussion_r1141334238
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
> @@ -89,6 +89,7 @@ python3.pkgs.buildPythonApplication rec {
>      description = "Manga reader for GNOME";
>      homepage = "https://valos.gitlab.io/Komikku/";
>      license = licenses.gpl3Plus;
> +    platforms = platforms.linux;

Hum... I didn't know about that for Python packages. I specified it following the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms) so it would have prebuilt binaries (not sure if I understood that right from the manual).

Taking a look at the [Guix builds](https://ci.guix.gnu.org/search?query=komikku%201.12.1%20spec:master&border-high-id=587618), they only build for Linux too (not that Guix runs on anything besides Linux and GNU Hurd), but well, I'm really not sure about it.

Should I revert my previous commit adding the `platforms` meta-attribute in that case?
