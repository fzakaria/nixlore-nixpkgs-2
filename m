From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK build broken referring to cairo-xlib under unknown circumstances
Date: Mon, 19 Apr 2021 01:44:30 +0000
Message-ID: <119841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119841
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Myself and at least one other person appear to have run into this issue in rapid succession.

The error in the build is as follows:
```
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency cairo-xlib found: NO (tried pkgconfig)
 
meson.build:516:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig
```

A solution listed on https://github.com/NixOS/nixpkgs/issues/102137 appears to work: set `environment.noXlibs = lib.mkForce false;`.

My question is why the heck is this even a problem and how do we fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119841
