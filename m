From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrent7z: init at 1.3
Date: Sun, 26 Dec 2021 17:40:33 +0000
Message-ID: <152228.rc775268359@nixpkgs.nixlore.dev>
In-Reply-To: <152228.patch.c033826f3960@nixpkgs.nixlore.dev>
References: <152228@nixpkgs.nixlore.dev> <152228.patch.c033826f3960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152228#discussion_r775268359
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/torrent7z/default.nix b/pkgs/tools/archivers/torrent7z/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    homepage = "https://github.com/BubblesInTheTub/torrent7z";
> +    description = "A fork of torrent7z, viz a derivative of 7zip that produces invariant .7z archives for torrenting";
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.cirno-999 ];
> +    mainProgram = "t7z";
> +    # RAR code is under non-free UnRAR license, but we remove it
> +    license = lib.licenses.gpl3Only;
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/BubblesInTheTub/torrent7z";
    description = "A fork of torrent7z, viz a derivative of 7zip that produces invariant .7z archives for torrenting";
    platforms = platforms.linux;
    maintainers = with maintainers; [ cirno-999 ];
    mainProgram = "t7z";
    # RAR code is under non-free UnRAR license, but we remove it
    license = licenses.gpl3Only;
  };
```
Avoids the repetition of lib.
