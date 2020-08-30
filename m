From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin fails to transcode due to dependency error in libpng16
Date: Sun, 30 Aug 2020 20:43:13 +0000
Message-ID: <96321.c683468357@nixpkgs.nixlore.dev>
In-Reply-To: <96321@nixpkgs.nixlore.dev>
References: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321#issuecomment-683468357
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the top of my head, I think you're right actually, `ffmpeg` is a dependency of `jellyfin` and the path to the binary is passed through a wrapper, so you should have `ffmpeg` from unstable.

If you do `systemctl cat jellyfin` and then `cat <path-of-jellyfin-in-the-systemd-service>`, can you tell me the version of `ffmpeg` you see in the wrapper?

The way I installed `jellyfin` on my system is this:
```nix
{
  nixpkgs.overlays = let
    unstable = import <nixpkgs-unstable> {};
  in [
    (self: super: {
      inherit (unstable) jellyfin;
    })
  ];

  services.jellyfin = {
    enable = true;
  };
}
```
and I do have `ffmpeg-4.3.1` set in the wrapper.
