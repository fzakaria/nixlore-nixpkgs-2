From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fwupd: fix aarch64 build
Date: Sat, 22 Jan 2022 13:00:36 +0000
Message-ID: <156167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156167
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/154708#issuecomment-1019218085
https://hydra.nixos.org/job/nixpkgs/staging-next/fwupd.aarch64-linux

The following changes are introduced in 1.5.6 and the plugin_synaptics option no longer exist:

https://github.com/fwupd/fwupd/pull/2753/files

With meson 0.60 the build will fail.

###### Things done

Use `meson_0_60` and build it on x86_64-linux with `-Dplugin_dell=false -Dplugin_synaptics_mst=false -Dplugin_synaptics_rmi=false -Dplugin_redfish=false -Dplugin_flashrom=true -Dplugin_msr=false`

(Feel free to change the merge base to master)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156167
base-commit: c09da2061b000fb33a706697e05d204e2d3a8723
