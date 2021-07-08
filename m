From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Thu, 08 Jul 2021 15:16:46 +0000
Message-ID: <126080.rc666290139@nixpkgs.nixlore.dev>
In-Reply-To: <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r666290139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    makeWrapper $out/nobin/com.github.rafostar.Clapper $out/bin/com.github.rafostar.Clapper --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
> +
> +    # Provide a CLI-friendly binary name.
> +    ln -s $out/bin/com.github.rafostar.Clapper $out/bin/clapper
> +  '';
> +
> +  meta = with lib; {
> +    description = "A GNOME media player built using GJS with GTK4 toolkit and powered by GStreamer with OpenGL rendering. ";

```suggestion
    description = "A GNOME media player built using GJS with GTK4 toolkit and powered by GStreamer with OpenGL rendering. ";
    longDescription = ''
      Clapper is a GNOME media player build using GJS with GTK4 toolkit.
      The media player is using GStreamer as a media backend and renders everything via OpenGL.
    '';
```
