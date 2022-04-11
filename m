From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vr-video-player and openvr init
Date: Mon, 11 Apr 2022 23:38:19 +0000
Message-ID: <95627.rc847820999@nixpkgs.nixlore.dev>
In-Reply-To: <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev> <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627#discussion_r847820999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp vr-video-player $out/bin/.vr-video-player
> +    cp -ar config $out
> +
> +    # Necessary because it will attempt to launch the SteamVR binary
> +    makeWrapper ${steam-run}/bin/steam-run $out/bin/vr-video-player \
> +      --add-flags $out/bin/.vr-video-player
> +
> +  '';

```suggestion
      --add-flags $out/bin/.vr-video-player
  '';
```
