From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.3 -> 3.12.5
Date: Fri, 15 Sep 2023 14:27:30 +0000
Message-ID: <255293.c1721373690@nixpkgs.nixlore.dev>
In-Reply-To: <255293@nixpkgs.nixlore.dev>
References: <255293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255293#issuecomment-1721373690
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex one issue, not with the package itself but with the NixOS module, I have been needing to move/copy/link the Gamescope's Vulkan layer and add it to `hardware.opengl.extraPackages` so that games detect the `VkLayer_FROG_gamescope_wsi` needed for HDR.

Should we move the `share/vulkan` directory from `$out` to its own output?

EDIT/NOTE: I don't know how layers like `mangohud` and `obs-vkcapture` are detected by simply adding them to `systemPackages` instead, but this doesn't happen with the module since we're adding gamescope using `security.wrappers`
