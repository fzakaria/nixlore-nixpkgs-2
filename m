From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Wed, 30 Aug 2023 14:02:05 +0000
Message-ID: <249654.c1699249882@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1699249882
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver nice. I dont use nixos right now (I should set it up again on my laptop..), but here are some comments:
gpu screen recorder no longer depends on glew and glfw so those can be removed.
I'm not sure if cudatoolkit is the correct dependency anymore. Before gpu screen recorder relied on cuda during compilation, but now libcuda.so/libcuda.so.1 is loaded at runtime instead. The minimal package that provides that .so file should be used as a dependency instead.
I dont know if it's possible, but it's preferable to add
```
setcap cap_sys_admin+ep gsr-kms-server
setcap cap_sys_nice+ep gpu-screen-recorder
```
to the install step which makes it a bit more comfortable to use (doesn't ask for root permission everytime you try to record/replay on amd/intel or wayland, which is more important when running replay at system startup).
It also supports `aarch64-linux`, but I dont know what the nixos policy is on platforms for packages.

That .gpu-screen-recorder wrapping will unfortunately cause an issue if you try to use the gui (gpu-screen-recorder-gtk), unless it's patched. The gui uses the cli directly. But yeah, gpu-screen-recorder-gtk also needs to be updated to match the cli version (latest master), or it wont work.

There is also a systemd service file for automatically starting gpu screen recorder at system startup: https://git.dec05eba.com/gpu-screen-recorder/plain/extra/gpu-screen-recorder.service but this is just an extra nice thing to have, not necessary.
