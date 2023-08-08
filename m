From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapGAppsHook should allow specifying search directories
Date: Tue, 08 Aug 2023 11:38:43 +0000
Message-ID: <247926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247926
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[By default](https://github.com/NixOS/nixpkgs/blob/919f78a5ce426e2a9a41a93afc999f2eacb283e5/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L56), `wrapGAppsHook` searches for executables to wrap in `bin/` and `libexec/`. This makes it very hard to use the hook for other directories (in my case, I need `lib/`, as that is where ROS 2 packages place their executables).

The Python wrapping hook, on the other hand, is [structured in such a way](https://github.com/NixOS/nixpkgs/blob/919f78a5ce426e2a9a41a93afc999f2eacb283e5/pkgs/development/interpreters/python/wrap.sh#L3) that the `wrapPythonProgramsIn` function can be called with any list of directories. It'd be great if we could structure `wrapGAppsHook` in this way as well.

/cc @jtojnar - you've done some work in this area in isolating `wrapGApp`. Is a change like the one I'm proposing appropriate?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247926
