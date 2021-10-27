From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: init at 0.2.0
Date: Wed, 27 Oct 2021 17:55:34 +0000
Message-ID: <143037.rc737714062@nixpkgs.nixlore.dev>
In-Reply-To: <143037.rc736870903@nixpkgs.nixlore.dev>
References: <143037@nixpkgs.nixlore.dev> <143037.rc736870903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143037#discussion_r737714062
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, gtk3
> +, withWayland ? false

This is sadly not an entirely unusual problem, renderdoc has the same "problem" - it straight up disables GLX in the build files if wayland is enabled.
