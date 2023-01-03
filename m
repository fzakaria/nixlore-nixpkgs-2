From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use ffmpeg_5
Date: Tue, 03 Jan 2023 15:27:13 +0000
Message-ID: <208889.rc1060693147@nixpkgs.nixlore.dev>
In-Reply-To: <208889.patch.b0f6cc813f4f@nixpkgs.nixlore.dev>
References: <208889@nixpkgs.nixlore.dev> <208889.patch.b0f6cc813f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208889#discussion_r1060693147
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -129,7 +129,7 @@ in stdenv.mkDerivation rec {
>    ++ lib.optionals waylandSupport [ wayland-scanner ];
>  
>    buildInputs = [
> -    ffmpeg
> +    ffmpeg_5

Considering the code compiles with both, I would much prefer that this override is done in `all-packages.nix` instead of here. The reason is that if someone wants to change the `ffmpeg` back to 4 for some, it makes much more sense to do:

```
mpv = mpv.override { ffmpeg = ffmpeg_4; }
```

Then:

```
mpv = mpv.override { ffmpeg_5 = ffmpeg_4; }
```
