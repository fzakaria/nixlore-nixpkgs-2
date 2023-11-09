From: "reinismu" <reinismu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to enable decklink support in ffmpeg-full
Date: Thu, 09 Nov 2023 16:27:11 +0000
Message-ID: <148203.c1804154130@nixpkgs.nixlore.dev>
In-Reply-To: <148203@nixpkgs.nixlore.dev>
References: <148203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148203#issuecomment-1804154130
X-GitHub-Login: reinismu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Vipers help in discord I got this far
```
{ pkgs, ... }:

let
  decklinkFfmpeg = pkgs.ffmpeg.overrideAttrs (oldAttrs: {
    configureFlags = oldAttrs.configureFlags ++ [ "--enable-nonfree" "--enable-decklink" ];
    buildInputs = oldAttrs.buildInputs ++ [
      pkgs.blackmagic-desktop-video
    ];
  });
in
{
  environment.systemPackages = [ decklinkFfmpeg ];
}
```

Issue is that decklink-sdk is not added to Nix packages. @hexchen As I am total beginner. Could you do your magic and create decklink-sdk package as well?
