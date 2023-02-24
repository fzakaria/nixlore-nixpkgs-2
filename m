From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Fri, 24 Feb 2023 21:09:07 +0000
Message-ID: <217424.rc1117650843@nixpkgs.nixlore.dev>
In-Reply-To: <217424.patch.410971fc3597@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.patch.410971fc3597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117650843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -161,13 +192,17 @@ stdenv.mkDerivation rec {
>      gappsWrapperArgs+=(
>        --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/"
>        --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"

```suggestion
      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${breeze-icons}/share"
```
we can combine this to generate less code
