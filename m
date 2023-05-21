From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: mesa on darwin
Date: Sun, 21 May 2023 17:20:09 +0000
Message-ID: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the situation of the mesa package on darwin is not optimal. This is because we are lugging around Mesa 22.3 just for darwin. We would like to remove Mesa 22.3 and find another solution in time for the NixOS 23.11 release cycle.

Several options were discussed in the Nixpkgs Dev matrix room:

- Get current mesa (23.1) to build for darwin; currently blocked by [upstream issue](https://gitlab.freedesktop.org/mesa/mesa/-/issues/8634) ; upstream contributions are most likely welcome
- Gate all places that depend on mesa with `!isDarwin` or `availableOn` if they can build without it
  Some common dependency chains seem to be `gtk3-x11 -> libepoxy -> libgl` and `graphviz -> libdevil -> libgl`.

Anything that uses mesa on darwin is being rendered purely using the CPU using llvmpipe anyways, since mesa does not have any driver backends that work on darwin.

Probably a combination of both reducing unreasonable dependencies on mesa, and making the latest version build, would be good

CC @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233265
