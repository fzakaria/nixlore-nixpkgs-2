From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi browser segfaults when experimental wayland support is enabled
Date: Sat, 06 Nov 2021 11:24:35 +0000
Message-ID: <144860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144860
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
λ vivaldi --enable-features=UseOzonePlatform --ozone-platform=wayland
[10172:10172:1106/142042.649664:ERROR:wayland_connection.cc(133)] Failed to load wayland client libraries.
[10172:10172:1106/142042.649687:FATAL:ozone_platform_wayland.cc(211)] Failed to initialize Wayland platform
[1106/142042.652325:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'vivaldi --enable-features=UseOz…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

In contrast, `chromium --enable-features=UseOzonePlatform --ozone-platform=wayland` works correctly. 

Given that vivaldi prints something about not being able to load wayland client libraries, I suspect the problem is on our side.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144860
