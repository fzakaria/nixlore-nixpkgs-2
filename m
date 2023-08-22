From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: init at 1.6.0
Date: Tue, 22 Aug 2023 13:56:11 +0000
Message-ID: <250640.rc1301690759@nixpkgs.nixlore.dev>
In-Reply-To: <250640.patch.38955360ce72@nixpkgs.nixlore.dev>
References: <250640@nixpkgs.nixlore.dev> <250640.patch.38955360ce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250640#discussion_r1301690759
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parrot/default.nix b/pkgs/applications/audio/parrot/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg yt-dlp ]}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description =
> +      "A hassle-free, highly performant, host-it-yourself Discord music bot ";

Trailing space in the text, and doesn't seem necessary to split across two lines. (Unless we have a length limit? But if you hit that with `meta.description`, prolly better to cut down the text there and add `meta.longDescription` instead?)

```suggestion
    description = "A hassle-free, highly performant, host-it-yourself Discord music bot";
```
