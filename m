From: "LunaTheFoxgirl" <LunaTheFoxgirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inochi2D: do not publish in-repo with branding
Date: Mon, 25 Apr 2022 20:13:29 +0000
Message-ID: <170315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170315
X-GitHub-Login: LunaTheFoxgirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As per the response from the team in https://github.com/NixOS/nixpkgs/pull/170283, I would again formally request that Inochi2D does **NOT** get packaged in to the nixpkgs repository or the NUR. Or at the very least that if you package Inochi Creator and Inochi Session that you remove all branding (logo & mascot) from the user interface via external patches.

The Inochi2D project does not allow our branding assets to be used in projects that may tarnish our image; as a part of our target userbase is marginalized people I find the response in the above PR to warrant us not wanting to associate with NixOS.

Additionally, it does not make sense to package the Inochi2D package as a dynamic library, as that would lead to multiple D runtimes being loaded at once and cause 2 garbage collectors to conflict, which could cause crashes. The main Inochi2D project is *only* officially available on the dub D package database.


## Technical details
Files to omit:
 - res/ada-tex.png
 - res/logo.png

Files with code referencing assets which needs to be patched:
- source/creator/windows/about.d
- source/creator/windows/notice.d
- source/creator/widgets/titlebar.d
- source/creator/widgets/mainmenu.d
- source/creator/core/package.d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170315
