From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 104.0.5112.101 -> 105.0.5195.52
Date: Wed, 31 Aug 2022 19:01:08 +0000
Message-ID: <189033.c1233312372@nixpkgs.nixlore.dev>
In-Reply-To: <189033@nixpkgs.nixlore.dev>
References: <189033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189033#issuecomment-1233312372
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is only one thing which depends on libffi in Chromium, //third_party/wayland. And that only depends on libffi if `use_system_libwayland` is false. This is not default in upstream Chromium.  And it appears we do in fact set this since a few days ago with https://github.com/NixOS/nixpkgs/commit/b6b51374fc7508aa4f3d90d24653fbc01ec3d1b3.

To just fix this we could easily patch [build/config/linux/libffi/BUILD.gn](https://source.chromium.org/chromium/chromium/src/+/refs/tags/105.0.5195.52:build/config/linux/libffi/BUILD.gn) to always use the cros toolchain path as the issue there only affects builds with non-pinned dependencies which doesn't matter for Nix.

So basically we have two options:
1. Switch use_system_libwayland to true, but either use an older wayland-protocols or fix Chromium to work with the newer one.
2. Patch libffi's build definition to make it build. The patch itself is very low-risk for Nix as the dependency is not suddently going to change version after it has been built, but we end up shipping a bunch of bundled Chromium Wayland code (which may or may not work).
