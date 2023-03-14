From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Tue, 14 Mar 2023 19:22:41 +0000
Message-ID: <221035.c1468697185@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1468697185
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having various issues with building the nvidia drivers for a few days now. I thought the issue was on my side at first, but there's something else going on I think.

Pulling in the latest commits on the `nixos-22.11` branch, `nix-build -A linuxPackages_6_2.nvidia_x11` simply fails to build for me:

```
/build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-connector.c:101:18: error: 'struct drm_connector' has no member named 'override_edid'
  101 |     if (connector->override_edid) {
      |                  ^~
make[3]: *** [/nix/store/2ldb15rc4vf2v05ca5vv7ik6l1gcz7p4-linux-6.2.5-dev/lib/modules/6.2.5/source/scripts/Makefile.build:252: /build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-connector.o] Error 1
```
Followed by a gargantuan list of `objtool` errors that, to be very honest, I don't understand. Building `linuxPackages_latest.nvidia_x11` instead does not give me the `objtool` errors, but still fails because of the `override_edid` member.

My first thought was that this has something to do with the `ibt=off` kernel paramater which was being set to `on` by default starting with kernal 6.2.0. However, a fix for that has already been backported to stable.

The build failure has been happening for me on kernel 6.2.0 and 6.2.3.
