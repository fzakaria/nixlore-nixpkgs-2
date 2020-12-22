From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 22:11:48 +0000
Message-ID: <107348.rc547531750@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547529751@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547529751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547531750
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libyaml
> +    libmodulemd
> +  ];
> +
> +  patches = stdenv.lib.optionals stdenv.isDarwin [ ./darwin.patch ];
> +
> +  prePatch = ''
> +    # According to #cmake on freenode, libdnf should bundle the FindLibSolv.cmake module

I got this from https://github.com/NixOS/nixpkgs/blob/8d5eb691015063863e5f962268d62c24b73c6ca7/pkgs/tools/misc/rpm-ostree/default.nix#L105

Without this:

```
-- Usable gpgme flavours found:  vanilla pthread
CMake Error at CMakeLists.txt:53 (find_package):
  By not providing "FindLibSolv.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "LibSolv", but
  CMake did not find one.

  Could not find a package configuration file provided by "LibSolv"
  (requested version 0.6.30) with any of the following names:

    LibSolvConfig.cmake
    libsolv-config.cmake

  Add the installation prefix of "LibSolv" to CMAKE_PREFIX_PATH or set
  "LibSolv_DIR" to a directory containing one of the above files.  If
  "LibSolv" provides a separate development package or SDK, be sure it has
  been installed.


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-libdnf-0.55.2.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/zd5v6zmlm95iq7k3xa05rdyz2bv3hv3a-libdnf-0.55.2.drv' failed with exit code 1
error: build of '/nix/store/zd5v6zmlm95iq7k3xa05rdyz2bv3hv3a-libdnf-0.55.2.drv' failed
```
