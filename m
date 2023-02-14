From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: harfbuzz: Backport fix for CVE-2023-25193 to stable
Date: Tue, 14 Feb 2023 22:55:03 +0000
Message-ID: <216392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216392
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #216225 updated harfbuzz to 7.0.0 in unstable. Version 7.0.0 fixes CVE-2023-25193 which affects all prior versions of harfbuzz, including version 5.2.0 currently in stable-22.11.

Unfortunately the following patches are not compatible with harfbuzz 5.2.0:
* https://github.com/harfbuzz/harfbuzz/commit/85be877925ddbf34f74a1229f3ca1716bb6170dc
* https://github.com/harfbuzz/harfbuzz/commit/8708b9e081192786c027bb7f5f23d76dbe5c19e8

@risicle Wanted to look at adapting one of the patches so that it applies to harfbuzz 5.2.0, so I didn't create a backport PR for 22.11 based on the update to 7.0.0. This issue serves to track the CVE until a suitable PR is created.

See https://nvd.nist.gov/vuln/detail/CVE-2023-25193

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216392
