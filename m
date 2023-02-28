From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python310Packages.pygame: fix build by pinning SDL2 to 2.24.2
Date: Tue, 28 Feb 2023 15:57:36 +0000
Message-ID: <218824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python310Packages.pygame: fix build by pinning SDL2 to 2.24.2
* SDL2_2_24: init at 2.24.2

Notes:

* This PR targets staging to avoid possible conflict with: #218725 ([tracking](https://nixpk.gs/pr-tracker.html?pr=218725))

* The name `SDL2_2_24` is odd, because version starts after `_`. Then, SDL2, 2 is also version, but also, not really? For example, with `SDL2_image_2_24`. So I followed that pattern. Version starting after `_`.
  -  Maybe SDL2 should be named `SDL_2`? That would make sense. Don't blame me!

* Can't fix `python311Packages.pygame`, which errors as:
  - `fatal error: longintrepr.h: No such file or directory`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218824
base-commit: 3e3c94bc4afbfb23b1a4f7e72452d751bb8d2115
