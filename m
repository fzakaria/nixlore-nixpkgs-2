From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Mon, 03 Apr 2023 14:28:02 +0000
Message-ID: <224483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds a k3s packaging README, and starts it off with a section on how I think we can reason about k3s versions.

This strategy is pretty much entirely copied from what @mweinelt described over here: https://github.com/NixOS/nixpkgs/pull/222604#issuecomment-1492008851

It's copied because I think it's a good idea, I should add.

Fortunately, k8s upstream switched to [supporting releases for a year](https://github.com/kubernetes/enhancements/blob/b077d00e2c418f3191e571482c891fa289563e8f/keps/sig-release/1498-kubernetes-yearly-support-period/README.md) (as of a while ago), which should let us keep NixOS release users on supported k8s/k3s versions.

-----

However, there's one thing I'm very much not sure about:

This document implicitly calls for removing versions of k3s from release branches when we cut a release.

However, I do not see a good place in the release checklist to make sure that bit actually happens.

I think the closest we have is the checklist in "branch off" here: https://github.com/NixOS/release-wiki/blob/d6d9e732904c8e002c65e333b5e4e5c956064596/src/Branch-Off.md

However, I'd feel kinda weird putting k3s in that checklist. Is there a better place to do this? Is there some way to make sure the k3s maintainers get pinged during the release process to verify there's only 1 version, it's the newest, and it will definitely have an appropriate duration of support?

I think even without that, this document is useful to have, but this issue seems like it's also a totally reasonable place to discuss the mechanics of that bit. I'd appreciate any insight!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224483
base-commit: e863220fb989fc63c140df98a060d4ec1e3a72aa
