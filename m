From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 20:42:12 +0000
Message-ID: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a bug in pytestCheckHook's `disabledTestFiles` when you supply multiple files. They get concatenated into a single string with spaces, and the loop doesn't actually iterate over each file.

This is the same issue as @jtojnar describes here with `buildFlagsArray`, I believe https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md. It's very subtle.

Not sure what the best way to fix it is. This particular line of bash is from @SuperSandro2000, but it won't work if any of the filenames contain whitespace, and it's not obvious to me if there's some other solution that would work for files that contain whitespace...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113153
base-commit: 056f697397f0971aac7f3e022f9b90dc80d194e9
