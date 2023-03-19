From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komikku: add infinitivewitch as maintainer
Date: Sun, 19 Mar 2023 10:24:45 +0000
Message-ID: <221923.rc1141325277@nixpkgs.nixlore.dev>
In-Reply-To: <221923.patch.fb5d78ff00be@nixpkgs.nixlore.dev>
References: <221923@nixpkgs.nixlore.dev> <221923.patch.fb5d78ff00be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221923#discussion_r1141325277
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
> @@ -89,6 +89,7 @@ python3.pkgs.buildPythonApplication rec {
>      description = "Manga reader for GNOME";
>      homepage = "https://valos.gitlab.io/Komikku/";
>      license = licenses.gpl3Plus;
> +    platforms = platforms.linux;

Usually we don't set meta.platforms for Python packages because they are not universal. The exception is when the package is explicitly more restricted, not made for run on other platforms - say, a GUI for Linux `modprobe`.

In this case you are restricting this specific package to run on Linux only.
Is there any reason to it? The package looks like something that can run in any platform - it is just a manga reader, it does not rely on low level interfaces to OS...
