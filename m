From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.youtube-quality: init at unstable-2020-02-11
Date: Thu, 03 Jun 2021 15:50:53 +0000
Message-ID: <125284.rc644913974@nixpkgs.nixlore.dev>
In-Reply-To: <125284.patch.5fec9ad6315c@nixpkgs.nixlore.dev>
References: <125284@nixpkgs.nixlore.dev> <125284.patch.5fec9ad6315c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125284#discussion_r644913974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/youtube-quality.nix b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
> @@ -0,0 +1,43 @@
> [...]
> +  + lib.optionalString oscSupport
> +    ''
> +      cp youtube-quality-osc.lua $out/share/mpv/scripts
> +    ''
> +  +
> +  ''
> +    runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/mpv/scripts
    cp youtube-quality.lua $out/share/mpv/scripts
  '' + lib.optionalString oscSupport ''
    cp youtube-quality-osc.lua $out/share/mpv/scripts
  '' + ''
    runHook postInstall
  '';
```
