From: "campbellcole" <campbellcole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot_4 (4.0-rc.1, 4.0-stable) fails to run due to X server error
Date: Thu, 02 Mar 2023 20:21:11 +0000
Message-ID: <219229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219229
X-GitHub-Login: campbellcole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `godot_4` package fails to run. This happens on both `4.0-stable`, currently in the master branch from PR #219029, and version `4.0-rc.1`, currently in the `nixos-unstable` branch. It builds successfully.

### Steps To Reproduce
1. Install + build `godot_4` package
2. Try to run it

### Expected behavior
It should execute without error.

### Screenshots
(can't take a screenshot, the application closes almost instantly)

### Additional context
There are quite a few different crash logs that have appeared for me, but some are more common than others. They all point to a problem with X server, but I have no idea how to find the actual problem.
```
Godot Engine v4.0.stable.custom_build - https://godotengine.org
OpenGL API 3.3.0 NVIDIA 525.89.02 - Compatibility - Using Device: NVIDIA Corporation - NVIDIA GeForce RTX 3070 Ti

X connection to :0 broken (explicit kill or server shutdown).
ERROR: BUG: Unreferenced static string to 0: GuiToggleOnDisabledMirrored
   at: unref (core/string/string_name.cpp:129)
ERROR: Pages in use exist at exit in PagedAllocator: N7Variant5Pools11BucketLargeE
   at: ~PagedAllocator (./core/templates/paged_allocator.h:140)
ERROR: Pages in use exist at exit in PagedAllocator: N7Variant5Pools12BucketMediumE
   at: ~PagedAllocator (./core/templates/paged_allocator.h:140)
ERROR: Pages in use exist at exit in PagedAllocator: N7Variant5Pools11BucketSmallE
   at: ~PagedAllocator (./core/templates/paged_allocator.h:140)
ERROR: BUG: Unreferenced static string to 0: interface_added
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: bus_layout_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: settings_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: menu_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: fallback_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: cell_selected
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: child_entered_tree
   at: unref (core/string/string_name.cpp:131)
```

That is the most common error for me, but several others appear occasionally:
```
Godot Engine v4.0.stable.custom_build - https://godotengine.org
OpenGL API 3.3.0 NVIDIA 525.89.02 - Compatibility - Using Device: NVIDIA Corporation - NVIDIA GeForce RTX 3070 Ti

[xcb] Extra reply data still left in queue
[xcb] This is most likely caused by a broken X extension library
[xcb] Aborting, sorry about that.
godot: xcb_io.c:673: _XReply: Assertion `!xcb_xlib_extra_reply_data_left' failed.
[1]    10870 IOT instruction (core dumped)  godot
```
```
Godot Engine v4.0.stable.custom_build - https://godotengine.org
OpenGL API 3.3.0 NVIDIA 525.89.02 - Compatibility - Using Device: NVIDIA Corporation - NVIDIA GeForce RTX 3070 Ti

[xcb] Unknown sequence number while processing queue
[xcb] You called XInitThreads, this is not your fault
[xcb] Aborting, sorry about that.
godot: xcb_io.c:278: poll_for_event: Assertion `!xcb_xlib_threads_sequence_lost' failed.
[1]    18288 IOT instruction (core dumped)  godot
```
```
Godot Engine v4.0.stable.custom_build - https://godotengine.org
OpenGL API 3.3.0 NVIDIA 525.89.02 - Compatibility - Using Device: NVIDIA Corporation - NVIDIA GeForce RTX 3070 Ti

X connection to :0 broken (explicit kill or server shutdown).
ERROR: BUG: Unreferenced static string to 0: _process_internal
   at: unref (core/string/string_name.cpp:129)
ERROR: BUG: Unreferenced static string to 0: _physics_process_internal
   at: unref (core/string/string_name.cpp:129)
ERROR: BUG: Unreferenced static string to 0: GuiToggleOnDisabledMirrored
   at: unref (core/string/string_name.cpp:129)
ERROR: Pages in use exist at exit in PagedAllocator: N7Variant5Pools11BucketLargeE
   at: ~PagedAllocator (./core/templates/paged_allocator.h:140)
ERROR: Pages in use exist at exit in PagedAllocator: N7Variant5Pools12BucketMediumE
   at: ~PagedAllocator (./core/templates/paged_allocator.h:140)
ERROR: Pages in use exist at exit in PagedAllocator: N7Variant5Pools11BucketSmallE
   at: ~PagedAllocator (./core/templates/paged_allocator.h:140)
ERROR: BUG: Unreferenced static string to 0: interface_added
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: frame_pre_draw
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: frame_post_draw
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: process_frame
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: physics_frame
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: bus_layout_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: settings_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: menu_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: fallback_changed
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: cell_selected
   at: unref (core/string/string_name.cpp:131)
ERROR: BUG: Unreferenced static string to 0: child_entered_tree
   at: unref (core/string/string_name.cpp:131)

================================================================
handle_crash: Program crashed with signal 11
Engine version: Godot Engine v4.0.stable.custom_build
Dumping the backtrace. Please include this when reporting the bug to the project developer.
ERROR: FATAL: Index p_index = 1 is out of bounds (size() = 0).
   at: get (./core/templates/cowdata.h:155)

================================================================
handle_crash: Program crashed with signal 4
Engine version: Godot Engine v4.0.stable.custom_build
Dumping the backtrace. Please include this when reporting the bug to the project developer.
ERROR: FATAL: Index p_index = 1 is out of bounds (size() = 0).
   at: get (./core/templates/cowdata.h:155)
[1]    14602 illegal hardware instruction (core dumped)  godot
```

### Notify maintainers

@Twey @shiryel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230222.988cc95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(campbell): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

CPU: `i7-13700KF`
GPU: `RTX 3070 Ti (525.89.02)`
RAM: `32GB`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219229
