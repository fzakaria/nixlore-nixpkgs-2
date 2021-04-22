From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: outdated runner fails silently
Date: Thu, 22 Apr 2021 20:22:52 +0000
Message-ID: <120263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120263
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The upstream GitHub Runner has a routine to update itself. As this cannot succeed with Nix, it's patched out.

When trying to run a workflow on an outdated self-hosted runner on NixOS, GitHub seems to send update events and won't schedule any jobs on the runner until it runs the latest version. Our patched Nix runner ignores those events which means that just nothing happens. Also, no error is reported. At the same time, the GitHub UI reports jobs as queued.

**Expected behavior**

1. Instead of ignoring those events entirely, print a warning that the runner is outdated and might not be able to run any jobs
2. At the same time, if possible, try to run workflows anyways. You've been warned.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120263
