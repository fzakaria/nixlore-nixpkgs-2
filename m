From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.autosubsync: init at unstable-2022-12-16
Date: Wed, 29 May 2024 16:07:28 +0000
Message-ID: <226938.rc1619149526@nixpkgs.nixlore.dev>
In-Reply-To: <226938.patch.00f09a201003@nixpkgs.nixlore.dev>
References: <226938@nixpkgs.nixlore.dev> <226938.patch.00f09a201003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226938#discussion_r1619149526
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --replace-warn 'alass_path = ""' 'alass_path = "${alass}/bin/alass-cli"'   \
> +      --replace-warn 'audio_subsync_tool = "ask"' 'audio_subsync_tool = "alass"' \
> +      --replace-warn 'altsub_subsync_tool = "ask"' 'altsub_subsync_tool = "alass"'
> +    runHook postPatch
> +  '';
> +
> +  scriptPath = "./";
> +  dontBuild = true;

```suggestion
```
this is [already the default] for `buildLua`

[already the default]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/mpv/scripts/buildLua.nix#L43
