From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 12 Oct 2022 13:21:47 +0000
Message-ID: <195556.c1276166721@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1276166721
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be nice, thanks! Checking for the presence of any files (or a `CMakeLists.txt` if you call into those via `add_subdirectory`) should be enough. Some other things I've noticed:

There are 2 slightly different ways of serialising the config that are used in Vita3K:
```c++
config::serialize_config(emuenv.cfg, emuenv.base_path)
```
```c++
config::serialize_config(emuenv.cfg, emuenv.cfg.config_path)
```
Replacing instances of the former with the latter fixes the initial setup getting stuck in a loop because the config value for `initial-setup` is stuck on `false`, though I haven't checked if that's caused by any other patching.

I tried setting the CMake option `VITA3K_FORCE_SYSTEM_BOOST` to `ON`, but it still rejects the system-installed Boost, seemingly because it's not statically-linked:
```
configuring boost
CMake Error at /nix/store/sfr4hzmsr67dq3p6wcfjjg7ds6rbfm2q-boost-1.77.0-dev/lib/cmake/Boost-1.77.0/BoostConfig.cmake:141 (find_package):
  Found package configuration file:

    /nix/store/sfr4hzmsr67dq3p6wcfjjg7ds6rbfm2q-boost-1.77.0-dev/lib/cmake/boost_filesystem-1.77.0/boost_filesystem-config.cmake

  but it set boost_filesystem_FOUND to FALSE so package "boost_filesystem" is
  considered to be NOT FOUND.  Reason given by package:

  No suitable build variant has been found.

  The following variants have been tried and rejected:

  * libboost_filesystem.so.1.77.0 (shared, Boost_USE_STATIC_LIBS=ON)

Call Stack (most recent call first):
  /nix/store/sfr4hzmsr67dq3p6wcfjjg7ds6rbfm2q-boost-1.77.0-dev/lib/cmake/Boost-1.77.0/BoostConfig.cmake:258 (boost_find_component)
  /nix/store/fdplvy1lp3fqnxbm5hzkbfpk3pibf4bv-cmake-3.22.3/share/cmake-3.22/Modules/FindBoost.cmake:594 (find_package)
  vita3k/CMakeLists.txt:73 (find_package)
  vita3k/CMakeLists.txt:82 (configure_boost)
```
I have to patch [this `Boost_USE_STATIC_LIBS`](https://github.com/Vita3K/Vita3K/blob/6fee4c788e4ac4ee9f9d51a3451fe9def578f29d/vita3k/CMakeLists.txt#L69) to `OFF` for it to work. The [un`FORCE`d top-level system Boost detection](https://github.com/Vita3K/Vita3K/blob/6fee4c788e4ac4ee9f9d51a3451fe9def578f29d/CMakeLists.txt#L93-L101) has the same problem. It's fine for a check or behind an `option` to make packaging easier but I see no practical reason to unconditionally enforce Boost being compiled statically.

Some `install` rules would be great as well. There are some right now… but they're from afew submodules you `add_directory` without i.e. using the `EXCLUDE_FROM_ALL` setting, so it's abunch of headers and static libraries that were using during the build of Vita3K instead of Vita3K itself. :smile:

Lastly, even with all of these things patched, launching a Homebrew game crashes when the renderers try to access the `base_path` to write log files:
```
terminate called after throwing an instance of 'boost::filesystem::filesystem_error'
  what():  boost::filesystem::create_directories: Read-only file system: "/nix/store/ai9j8cyp8zrc3nc37fgvx8q6bv1nng0q-vita3k-unstable-2022-10-12/lib/vita3k/shaderlog/ROWS000001"
```
I tried to override the path that the renderers get during initialisation in [vita3k/app/src/app_init.cpp:185](https://github.com/Vita3K/Vita3K/blob/45bdd66556b6c6c49411c58c0aeb8f12973cf40c/vita3k/app/src/app_init.cpp#L185) but that causes a crash on startup when it tries to access the `shaders-builtin` data (which *is* at `base_path`). I could now start setting up a wrapper around the binary to copy those shaders to `~/.local/share/Vita3K/Vita3K` or do more elaborate patching to the source code so only the logs go to that directory, but I'm gonna have to get back to doing other stuff in abit… maybe I'll do the wrapper approach later down the week.
