From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Sun, 03 Apr 2022 00:15:30 +0000
Message-ID: <105087.rc841133697@nixpkgs.nixlore.dev>
In-Reply-To: <105087.patch.9254c6811ec5@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev> <105087.patch.9254c6811ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#discussion_r841133697
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/sdl/i_system.c \
> +        --replace '@wadlocation@' $out
> +  '';
> +
> +  preConfigure = ''
> +    7z x ${assets} -o"/build/source/assets" -aos
> +    7z x ${assets_optional} -o"/build/source/assets" -aos

```suggestion
    7z x ${assets} -o"${src}/assets" -aos
    7z x ${assets_optional} -o" ${src}/assets" -aos
```
