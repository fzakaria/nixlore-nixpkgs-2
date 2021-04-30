From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 30 Apr 2021 19:46:31 +0000
Message-ID: <95098.rc624151524@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc624016905@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc624016905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r624151524
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  preConfigure = ''
> +    intltoolize
> +  '';
> +
> +  # The unreleased master branch looks after libenchant2 by default.
> +  # So this would not be needed in the next release.
> +  prePatch = ''
> +    substituteInPlace src/GnomeSubtitles/Execution/gnome-subtitles.exe.config \

That patch does not apply.... I believe this would apply: https://gitlab.gnome.org/GNOME/gnome-subtitles/-/compare/gnome-subtitles-1.6...bae6f6d853c70ede461440ce8002913ea1472089 but can't find a way to turn it into a patch... adding `.patch` at the end does not work
