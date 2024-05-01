From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-slicing: init at 0-unstable-2017-11-25
Date: Wed, 01 May 2024 11:22:28 +0000
Message-ID: <254415.rc1586198773@nixpkgs.nixlore.dev>
In-Reply-To: <254415.patch.63cad4183d4c@nixpkgs.nixlore.dev>
References: <254415@nixpkgs.nixlore.dev> <254415.patch.63cad4183d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254415#discussion_r1586198773
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-slicing.nix b/pkgs/applications/video/mpv/scripts/mpv-slicing.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +  dontCheck = true;
> +
> +  postPatch = ''
> +    substituteInPlace slicing.lua \
> +        --replace ffmpeg ${ffmpeg}/bin/ffmpeg

```suggestion
        --replace ffmpeg ${lib.getExe ffmpeg}
```
