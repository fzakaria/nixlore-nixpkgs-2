From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix configure errors on native armv7l-linux
Date: Thu, 09 Mar 2023 15:04:08 +0000
Message-ID: <220327.rc1131161645@nixpkgs.nixlore.dev>
In-Reply-To: <220327.patch.d7867e8b8cc4@nixpkgs.nixlore.dev>
References: <220327@nixpkgs.nixlore.dev> <220327.patch.d7867e8b8cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220327#discussion_r1131161645
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -34,7 +34,7 @@
>  , withCaca ? withFullDeps # Textual display (ASCII art)
>  , withCelt ? withFullDeps # CELT decoder
>  , withCrystalhd ? withFullDeps
> -, withCuda ? withFullDeps && (with stdenv; (!isDarwin && !isAarch64))
> +, withCuda ? withFullDeps && (with stdenv; (!isDarwin && !isAarch32 && !isAarch64))

```suggestion
, withCuda ? withFullDeps && (with stdenv; (!isDarwin && !hostPlatform.isAarch))
```
