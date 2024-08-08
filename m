From: "mrexodia" <mrexodia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Thu, 08 Aug 2024 22:22:26 +0000
Message-ID: <144170.c2276783930@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-2276783930
X-GitHub-Login: mrexodia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are mistaken.

Forgive my ignorance, I mostly used Windows and sometimes Linux but I never used Nix. Why is there a need to specify an absolute path for `CMAKE_INSTALL_XXDIR` in Nix? Are the `include` and `lib` paths ever completely separated from each other on the filesystem? And if so, isn't there a relative form that would achieve the same result? My understanding is that Nix installs every package version in its own 'store' based on the package hash/name/version (like `/nix/store/bq106wng1cqk8r4y1y7yh5h7cz49jxpv-libyaml-cpp-0.7.0/`), so wouldn't a path relative to the (absolute) `${prefix}` also work?

> The next paragraph to the one you highlighted explicitly says absolute paths are allowed.

The documentation specifically says that absolute paths are allowed, but discouraged because it does not work with other CMake features:

> While absolute paths are allowed, **they are not recommended** as they do not work with the cmake --install command's [--prefix](https://cmake.org/cmake/help/latest/manual/cmake.1.html#cmdoption-cmake--install-0) option, or with the [cpack](https://cmake.org/cmake/help/latest/manual/cpack.1.html#manual:cpack(1)) installer generators. In particular, there is no need to make paths absolute by prepending [CMAKE_INSTALL_PREFIX](https://cmake.org/cmake/help/latest/variable/CMAKE_INSTALL_PREFIX.html#variable:CMAKE_INSTALL_PREFIX); this prefix is used by default if the DESTINATION is a relative path.

To be clear, I do not particularly care about what is in the pkg-config file. My issue is with the **CMake install prefix** (eg `<lib>Config.cmake`), which are supposed to be fully relocatable. Does Nix care about these at all, or is pkg-config always used?

> However, you are right that using CMAKE_INSTALL_FULL_<dir> form is suboptimal. The proper form for pkg-config is joining the non-_full_ variable to ${prefix} literal string as described in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files

Thanks for the resource, I will try to implement a proper fix in the capstone repository.
