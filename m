From: "Noir-" <Noir-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin fails to transcode due to dependency error in libpng16
Date: Sun, 30 Aug 2020 16:08:14 +0000
Message-ID: <96321.c683438720@nixpkgs.nixlore.dev>
In-Reply-To: <96321@nixpkgs.nixlore.dev>
References: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321#issuecomment-683438720
X-GitHub-Login: Noir-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I can see is that there's a way older ffmpeg version configured in my installation because I'm on the stable channel: `/nix/store/nc7ic78k0zl3b9ar9kcin9pw93lfhwaw-ffmpeg-3.4.7-bin/bin/ffmpeg`

Could this be the crucial difference in our installations. I installed Jellyfin from unstable because I needed the fixes in upstream. I included it like this:
```
let
  unstable = import <nixos-unstable> {};
in
{
  disabledModules = [ "services/misc/jellyfin.nix" ];
  imports =
  [
    ./hardware-configuration.nix
    <nixos-unstable/nixos/modules/services/misc/jellyfin.nix>
  ];
  services.jellyfin = {
    enable = true;
    package = unstable.jellyfin;
  };
}
```
The other transcoding options are identical. Do you know what would be the preferred way to include ffmpeg from the other channel? I'd like to try that before I continue with the other steps you suggested.
