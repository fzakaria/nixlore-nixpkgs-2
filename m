From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Fri, 15 Sep 2023 17:01:09 +0000
Message-ID: <255070.c1721586480@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-1721586480
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae maybe I didn't make myself clear, but I was trying to suggest that we'd have both `/run/current-system/sw/drivers` and `/run/booted-system/sw/drivers`: one corresponds to the last switched-to configuration, and the latter corresponds to the configuration booted from. Then we'd make all of `/run/opengl-driver/lib` link to `/run/current-system/sw/drivers` (equivalent to what we do now), except for `libcuda.so` (and, maybe, `libnvidia-ml.so` - as much as would be required to make cuda work), which we'd make to point at the old/booted system instead

EDIT: RE: https://github.com/NixOS/nixpkgs/pull/158079

Wonderful! I forgot that wasn't just about naming the nixos option. So we might just merge that PR, and then make the indirection in `addOpenGLRunpath.driverLink` more granular on NixOS, by redirecting chosen libraries to the `/run/booted-system/drivers` instead of `/run/current-system/drivers`
