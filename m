From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium initial_preferences is not read
Date: Sun, 19 Sep 2021 20:53:36 +0000
Message-ID: <138570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138570
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some preferences can not be set via a enterprise policy. These can only be changed for newly created profiles by creating an `initial_preferences` file.

I was expecting it to read `/etc/chromium/initial_preferences`, but strace told me it only looks at `/nix/store/ys7kd25ibqy3vf1rzsc0bh3xlaw12v2g-chromium-unwrapped-95.0.4638.10/libexec/chromium/initial_preferences`.

One should be able to add an initial_preferences file without recompiling chromium.

We should probably patch this function: https://source.chromium.org/chromium/chromium/src/+/main:chrome/browser/first_run/first_run_internal_linux.cc;l=21?q=kinitialpref

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138570
