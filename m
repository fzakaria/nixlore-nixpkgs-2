From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-freeze-filter: init at 0.3.3
Date: Mon, 28 Aug 2023 11:04:52 +0000
Message-ID: <251613.rc1307283272@nixpkgs.nixlore.dev>
In-Reply-To: <251613.patch.fc0e6da3781a@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev> <251613.patch.fc0e6da3781a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613#discussion_r1307283272
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Plugin for OBS Studio to freeze a source using a filter";
> +    homepage = "https://github.com/exeldro/obs-freeze-filter";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```

`licenses.gpl2` is deprecated.
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206

Deciding between `gpl2Only` and `gpl2Plus` comes down whether upstream has the "or later" section.
E.g. in the header of the files, or explicitly in stated in the readme.

In this case here, it's `gpl2Only` :)
