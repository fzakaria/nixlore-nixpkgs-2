From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Mon, 25 Jan 2021 11:21:08 +0000
Message-ID: <110582.rc563648085@nixpkgs.nixlore.dev>
In-Reply-To: <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev> <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#discussion_r563648085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -1,10 +1,37 @@
> [...]
> +    ffmpeg
> +    vlc
> +  ];
> +  wrapCommand = lib.optionalString (builtins.length pluginDeps != 0) ''
> +    wrapProgram $out/opt/REAPER/reaper \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath pluginDeps}"
> +  '';
> +

```suggestion
```
