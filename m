From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 16:20:57 +0000
Message-ID: <88767.rc429652505@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632333@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429652505
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
> +    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
> +  };
> +
> +  osk_desktop = writeText "sm.puri.OSK0.desktop" ''

I misunderstood. The build system produces `$out/share/applications/sm.puri.OSK0.desktop` and `$out/share/applications/sm.puri.Phosh.desktop`, with proper translations and everything.

`$out/share/applications/sm.puri.OSK0.desktop` however refers to a non-existing `$out/bin/phosh-osk-stub`. This sounds like a bug in their build system, or where's that stub supposed to come from?
