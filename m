From: "YaaZ" <YaaZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use system Freetype and Harfbuzz for OpenJDK 11-17
Date: Sat, 25 Jun 2022 18:52:17 +0000
Message-ID: <179058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179058
X-GitHub-Login: YaaZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We started getting reports about JVM crashes in Harfbuzz calls when installed from Nix: https://youtrack.jetbrains.com/issue/JBR-3348

Turned out the process has duplicate Harfbuzz symbols: bundled with JDK in `libfontmanager.so` and system `libharfbuzz.so` and that's bad, especially when they're of different versions.

So this PR makes OpenJDK use system Freetype and Harfbuzz to avoid conflicts

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179058
base-commit: a58a2df4161231ce8196ad3c17f232a61c780b3a
