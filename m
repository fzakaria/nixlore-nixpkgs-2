From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbox-terminal: init at 0.12.0
Date: Tue, 27 Sep 2022 17:16:42 +0000
Message-ID: <189425.rc981514895@nixpkgs.nixlore.dev>
In-Reply-To: <189425.rc979984757@nixpkgs.nixlore.dev>
References: <189425@nixpkgs.nixlore.dev> <189425.rc979984757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189425#discussion_r981514895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/marble.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/marble.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    vala
> +    gtk3

This should be fixed upstream by switching to `meson.post_install()` which supports both gtk3 and gtk4. Example: https://gitlab.gnome.org/GNOME/gnome-logs/-/merge_requests/46
