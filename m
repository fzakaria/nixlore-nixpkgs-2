From: "mrexodia" <mrexodia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Thu, 08 Aug 2024 21:05:06 +0000
Message-ID: <144170.c2276650065@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-2276650065
X-GitHub-Login: mrexodia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion this is a bug in Nix. The table in the documentation clearly shows the CMAKE_INSTALL_XXXDIR variables are supposed to be relative paths:

![image](https://github.com/user-attachments/assets/58da83fe-d408-4d96-b929-108fed91d8cc)

The `GNUInstallDirs` documentation confirms this: https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html#module:GNUInstallDirs:

![image](https://github.com/user-attachments/assets/cff6db65-6e08-4be9-8147-6c17c0134c09)

The PR that referred this issue (https://github.com/capstone-engine/capstone/pull/2134) actually broke the fundamental assumption that CMake install prefixes are relocatable (at least they are supposed to be). Documentation around CMake packages is rather lacking, but also this page explains that all these paths are relative to the `CMAKE_INSTALL_PREFIX`: https://cmake.org/cmake/help/latest/guide/importing-exporting/index.html

This variable can even be set at install-time:

```
cmake --install build --prefix build/install
```

So all uses of the value of `CMAKE_INSTALL_PREFIX` at configure-time are almost guaranteed to be incorrect (https://cmake.org/cmake/help/latest/variable/CMAKE_INSTALL_PREFIX.html).
