From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde/plasma: 5.25.0 -> 5.25.1
Date: Sat, 25 Jun 2022 20:59:47 +0000
Message-ID: <178500.rc906723650@nixpkgs.nixlore.dev>
In-Reply-To: <178500.patch.d6b20ea2cf21@nixpkgs.nixlore.dev>
References: <178500@nixpkgs.nixlore.dev> <178500.patch.d6b20ea2cf21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178500#discussion_r906723650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/plasma-framework.nix b/pkgs/development/libraries/kde-frameworks/plasma-framework.nix
> @@ -17,4 +17,12 @@ mkDerivation {
> [...]
> +  patches = [
> +    # FIXME: remove on kf5.96
> +    (fetchpatch {
> +      name = "fix-thumbnails-task-manager.patch";
> +      url = "https://invent.kde.org/frameworks/plasma-framework/-/commit/dff1b034c1162062aa2292099d3d01fc53dafdf6.patch";
> +      sha256 = "sha256-0162bi3J5bl5BmmUSrhxxy8MpLtSXkdHGK8wMcS5BB8=";
> +    })
> +  ];

patches should be between src and the inputs. Since we have no sources in this file I would put it between pname and nativeBuildInputs.
