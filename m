From: "lelit" <lelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possibly misleading/wrong explanation of fonts.fontDir.enable option
Date: Mon, 04 Oct 2021 15:37:39 +0000
Message-ID: <140496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140496
X-GitHub-Login: lelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The description of the `fonts.fontDir.enable` options says:

> Whether to create a directory with links to all fonts in /run/current-system/sw/share/X11/fonts.

but since NixOS 21.05 it does not do that, when set to `true`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following configuration: `fonts = { enableDefaultFonts = true; fontDir = { enable = true; }; };`

### Expected behavior
Accordingly to the documentation, and what happened before 21.05, the set of _default fonts_ should be collected inside a subdirectory of `/run/current-system/sw/share`.

### Additional context
Commit eda7e23ea4c276e593bb399e552a5701a6e725f1 removed the `environment.pathsToLink = [ "/share/X11-fonts" ];`, replacing that with a new entry in the `services.xserver.filesSection` option. 

Given that my usage does not involve the X server at all (it's a web application that requires some of those fonts to build a `PDF` report), as a workaround I re-added that `pathsToLink` setting in the app configuration.

Am I missing something, or should the documentation be rectified?

### Notify maintainers
@rnhmjoj, author of ref'ed commit
@lyodaom, committer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140496
