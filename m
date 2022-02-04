From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Fri, 04 Feb 2022 14:19:05 +0000
Message-ID: <135024.c1030030941@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-1030030941
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The unfortunate reality is that the file is named the same nvidia_icd.json, so one will overwrite the other... We could start installing the drivers with the arch suffixed, similar to mesa which has radeon_icd.x86_64.json

For reference, in case this change gets resurrected as a result of https://github.com/ValveSoftware/Dota-2/issues/2018, there are basically three ways to do multilib/multiarch Vulkan drivers:

1. Have a JSON manifest per architecture with different names and optionally different content, like Mesa; or
2. Arrange for the content to be literally identical, and only have one JSON manifest shared between architectures:
    a. reference the actual library by its SONAME only, like `libGLX_nvidia.so.0`, and then arrange for it to be findable via `LD_LIBRARY_PATH` or `ld.so.cache`, like the NVIDIA proprietary driver on e.g. Debian; or
    b. reference the actual library with special tokens that are expanded by `ld.so`, like `/usr/${LIB}/libGLX_nvidia.so.0`; or
3. Use multiple directories, and set `VK_ICD_FILENAMES` or `XDG_DATA_DIRS` to force the search path

I agree that the way Mesa does it (option 1) is likely to be easiest for an OS distributor.

Option 2a might not be an option on NixOS in general, but for the FHS-like container that is used to run Steam, it could probably be made to work.

Option 2b might not work on NixOS, it depends how you configure glibc. It would only work if `${LIB}` has different expansions for x86_64 and i386 loaders.
