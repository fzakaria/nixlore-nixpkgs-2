From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consider: mpv should use ffmpeg-full to include things like v4l2 support, etc
Date: Sat, 22 Jul 2023 09:43:10 +0000
Message-ID: <244565.c1646544427@nixpkgs.nixlore.dev>
In-Reply-To: <244565@nixpkgs.nixlore.dev>
References: <244565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244565#issuecomment-1646544427
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...just override it yourself if you need it?
```nix
{ pkgs ? import <nixpkgs> {}, ... }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    (mpv-unwrapped.override { ffmpeg_5 = ffmpeg_5.override { withV4l2 = true; }; })
  ];
}
```
