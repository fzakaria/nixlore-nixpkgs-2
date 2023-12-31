From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Sun, 31 Dec 2023 13:17:48 +0000
Message-ID: <238757.rc1438882768@nixpkgs.nixlore.dev>
In-Reply-To: <238757.r1799655466@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.r1799655466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1438882768
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ttaenc/default.nix b/pkgs/applications/audio/ttaenc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Lossless compressor for multichannel 8, 16 and 24 bits audio data, with the ability of password data protection";
> +    homepage = "https://sourceforge.net/projects/tta/";
> +    license = with licenses; [ gpl3Only lgpl3Only ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ natsukagami ];

```suggestion
    mainProgram = "ttaenc";
    maintainers = with maintainers; [ natsukagami ];
```
please add meta.mainProgram, it get's used by things like `nix run` and `lib.getExe` so they don't just guess.
