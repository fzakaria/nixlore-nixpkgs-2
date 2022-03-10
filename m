From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Fix NVENC, NVDEC acceleration
Date: Thu, 10 Mar 2022 18:52:45 +0000
Message-ID: <163491.c1064385734@nixpkgs.nixlore.dev>
In-Reply-To: <163491@nixpkgs.nixlore.dev>
References: <163491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163491#issuecomment-1064385734
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it, it doesn't work, you need either

```
PrivateDevices = false;
``` 
or 

```
DeviceAllow = [ "char-drm rw" "char-nvidia-frontend rw" "char-nvidia-uvm rw" ];
```

`DeviceAllow` is safer, but this whitelist might not be enough to make the other hardware accelerators work (OpenMAX OMX, AMD AMF, etc). I tested it with NVDEC/NVENC though, and it works perfectly.



> I don't have a GPU in my jellyfin server to verify/test but the value of `RestrictAddressFamilies` and the [removal](https://github.com/jellyfin/jellyfin/commit/92448ffabd3236b6637492f0937d252d9d35d0ad) of `ProtectClock = true;` now match the [upstream service file](https://github.com/jellyfin/jellyfin/blob/1e80ba0462845a6ee5f7deb048b89d55ab90649c/debian/jellyfin.service).


This version still has `PrivateDevice = true;`, unlike the upstream service file
