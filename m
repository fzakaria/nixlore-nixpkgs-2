From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "root: enable root7"
Date: Fri, 28 Apr 2023 02:26:45 +0000
Message-ID: <228633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228633
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#226351
Closes: #228616

Apparently it broke darwin builds, and, possibly, enabled C++17 on Linux:
https://github.com/root-project/root/blob/3e712217dfb1eb7e22ecef2b7b38a7fb1f1ea8e2/cmake/modules/RootBuildOptions.cmake#L399-L406

I don't think we should enforce C++17 just yet, hence, a revert.

cc @yipengsun @ShamrockLee

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228633
base-commit: c1f6f7307f0c1c6c740d4136a72494c8b4ed18ee
