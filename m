From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: keep $ORIGIN in Runpaths?
Date: Fri, 07 Apr 2023 23:17:44 +0000
Message-ID: <225240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

We've just observed `libnvrtc.so` unsuccessfully dlopen()-ing `libnvrtc-builtins.so`: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1499921055. The former had an empty Runpath (except for `/run/opengl-driver/lib`). Presumably, before autoPatchelf hook it must have been `$ORIGIN`, since the two libraries live in the same directory. I think we should respect and even prefer `$ORIGIN`

I suggest we modify the autopatchelf script so as to accommodate:

1. forcefully appending `$ORIGIN` to the runpaths,
2. and optionally replacing absolute paths with `$ORIGIN`, when they coincide with the modified library's installation path

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225240
