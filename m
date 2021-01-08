From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-loader: pkgconfig description's include path points to missing directory
Date: Fri, 08 Jan 2021 11:32:25 +0000
Message-ID: <108766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108766
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `vulkan-loader.dev` there is a file `lib/pkgconfig/vulkan.pc` which has the following contents:

```pkgconfig
prefix=/nix/store/xz0p14g63sahdk8bfqsyk8qvahp49my3-vulkan-loader-1.2.162.0
exec_prefix=/nix/store/xz0p14g63sahdk8bfqsyk8qvahp49my3-vulkan-loader-1.2.162.0
libdir=/nix/store/xz0p14g63sahdk8bfqsyk8qvahp49my3-vulkan-loader-1.2.162.0/lib
includedir=/nix/store/n3d8q3h7qdmx2zy2yxwn8zxjx6l9rsh0-vulkan-loader-1.2.162.0-dev/include

Name: Vulkan-Loader
Description: Vulkan Loader
Version: 1.2.162
Libs: -L${libdir} -lvulkan
Libs.private:  -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc
Cflags: -I${includedir}
```

The `includedir` field points to `${vulkan-loader.dev}/include` but it should probably point to `${vulkan-headers}/include`

@Ralith

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108766
