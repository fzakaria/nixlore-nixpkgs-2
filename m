From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amdgpu: add option for Display Core support
Date: Mon, 11 Jan 2021 23:08:08 +0000
Message-ID: <107400.c758281364@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400#issuecomment-758281364
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6800XT works by default on arch but not on nixos as reported by @wiltaylor

ARCH https://github.com/archlinux/svntogit-packages/blob/af2aa8baea48af5dc732e9e46c3e6c60666781d6/trunk/config#L6100
```
# Display Engine Configuration
#
CONFIG_DRM_AMD_DC=y
CONFIG_DRM_AMD_DC_DCN=y
CONFIG_DRM_AMD_DC_DCN3_0=y
CONFIG_DRM_AMD_DC_HDCP=y
CONFIG_DRM_AMD_DC_SI=y
# end of Display Engine Configuration
```

NIXOS `zcat /proc/config.gz > kernelconfig`
```
# Display Engine Configuration
#
CONFIG_DRM_AMD_DC=y
CONFIG_DRM_AMD_DC_DCN=y
# CONFIG_DRM_AMD_DC_DCN3_0 is not set
# CONFIG_DRM_AMD_DC_HDCP is not set
# CONFIG_DRM_AMD_DC_SI is not set
# end of Display Engine Configuration
```
