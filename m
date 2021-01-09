From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 21:57:16 +0000
Message-ID: <108835.rc554477764@nixpkgs.nixlore.dev>
In-Reply-To: <108835.rc554444123@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.rc554444123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554477764
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +, wine
> +, boost
> +, libxcb
> +}:
> +
> +let
> +  # Derived from subprojects/bitsery.wrap
> +  bitsery = rec {

For context, those patches are for providing Meson build definitions for those libraries since they don't come with them out of the box. I don't know how those situations are normally handled in Nix. For yabridge 3.0/the current master branch yabridge also has to patch a copy of the VST3 SDK during the build process so it can be built with winegcc. That may be a bit more difficult to package (but that's a future concern).
