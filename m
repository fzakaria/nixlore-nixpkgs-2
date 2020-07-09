From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Thu, 09 Jul 2020 08:54:43 +0000
Message-ID: <91504.c656001924@nixpkgs.nixlore.dev>
In-Reply-To: <91504@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-656001924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, programs typically have hardcoded path to their libdir in the code so you would need to install the plug-ins to that path. That is not possible since store paths are immutable. One way to achieve that is to patch the source code to accept some writeable path like `/run/current-system/sw/lib/evolution-data-server`, or an environment variable that can be passed at runtime. (Example patches: [ofono](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/tools/networking/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch), [nautilus](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/desktops/gnome-3/core/nautilus/extension_dir.patch), [dleyna-core](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/development/libraries/dleyna-core/0001-Search-connectors-in-DLEYNA_CONNECTOR_PATH.patch), [gsignond](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/development/libraries/gsignond/plugin-load-env.patch); example postprocessing: [thunar](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/desktops/xfce/core/thunar/wrapper.nix), [gsignond](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/development/libraries/gsignond/wrapper.nix), [zathura](https://github.com/NixOS/nixpkgs/blob/141f9ce8073ac98205acaae18ea0f550fbba2b3d/pkgs/applications/misc/zathura/wrapper.nix)). But that might be too much work since there are like ten different plug-in directories, so maybe approach I mentioned [above](https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-655816325) will be easier.

Actually, this is further complicated by the fact that they need to be installed to e-d-s tree, not evolution.
