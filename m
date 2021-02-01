From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkg-config include directory
Date: Mon, 01 Feb 2021 19:54:39 +0000
Message-ID: <108890.c771116149@nixpkgs.nixlore.dev>
In-Reply-To: <108890@nixpkgs.nixlore.dev>
References: <108890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108890#issuecomment-771116149
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to have broken `vulkan-loader` on my system. The added check is the following:

```shell
grep -q "${vulkan-headers}/include" $dev/lib/pkgconfig/vulkan.pc
```

But `vulkan.pc` contains the following:

```
prefix=/nix/store/rmsyd1xzrg4vvmq7vx6gaa5phiqb6lfd-vulkan-loader-1.2.162.0
exec_prefix=/nix/store/rmsyd1xzrg4vvmq7vx6gaa5phiqb6lfd-vulkan-loader-1.2.162.0
libdir=/nix/store/rmsyd1xzrg4vvmq7vx6gaa5phiqb6lfd-vulkan-loader-1.2.162.0/lib
includedir=/nix/store/xb9k68zm2s1bm3p9ybmw559awzcx5b13-vulkan-loader-1.2.162.0-dev/include

Name: Vulkan-Loader
Description: Vulkan Loader
Version: 1.2.162
Libs: -L${libdir} -lvulkan
Libs.private:  -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc
Cflags: -I${includedir}
```

There is no reference to `${vulkan-headers}/include` in the pkgconfig file and thus the new check fails.

Is the added `CMAKE_INSTALL_INCLUDEDIR` suppose to change the path of the `includedir` in the pkgconfig file?
