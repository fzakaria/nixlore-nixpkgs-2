From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 104.0.5112.101 -> 105.0.5195.52
Date: Wed, 31 Aug 2022 19:21:03 +0000
Message-ID: <189033.c1233330200@nixpkgs.nixlore.dev>
In-Reply-To: <189033@nixpkgs.nixlore.dev>
References: <189033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189033#issuecomment-1233330200
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that the error in https://github.com/NixOS/nixpkgs/commit/b6b51374fc7508aa4f3d90d24653fbc01ec3d1b3 is actually suspicious:
```
In file included from ../../third_party/wayland/src/src/wayland-client.h:40:
```
That file is part of //third_party/wayland:wayland_client which is only defined if `use_system_libwayland=false`.

Do we have a build log for 105 with `use_system_libwayland=true`?
EDIT: It appears as if the log at https://github.com/NixOS/nixpkgs/pull/188440#issuecomment-1229018830 shows the issue more clearly.

It appears like the underlying problem is with include directories around the unbundled libwayland. If we look at an excerpt from that log:
```
In file included from ../../third_party/vulkan-deps/vulkan-headers/src/include/vulkan/vulkan.h:41:
In file included from ../../third_party/wayland/src/src/wayland-client.h:40:
```
Here the Vulkan headers pull in <wayland-client.h> which ends up pointing to the *bundled* `third_party/wayland` which really shouldn't happen for an unbundled build. The compatibility issue around libwayland might go away if we consistently build with the unbundled one.
