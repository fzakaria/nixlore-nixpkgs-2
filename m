From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa updates trigger too many Darwin rebuilds
Date: Fri, 31 Dec 2021 10:58:21 +0000
Message-ID: <152910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152910
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if Mesa is even required on Darwin but I think it definitely shouldn't cause more rebuilds on Darwin than on Linux.

CI currently reports 1001-2500 rebuilds on Linux and 5001+ rebuilds on Darwin (see e.g. https://github.com/NixOS/nixpkgs/pull/152678).

For https://github.com/NixOS/nixpkgs/pull/147421 CI reported 2501-5000 rebuilds on Darwin but for the next PR (https://github.com/NixOS/nixpkgs/pull/141793) this increased to 5001+ rebuilds.

Mesa updates are merged though staging-next as staging is too slow for the biweekly releases.

@NixOS/darwin-maintainers I'll leave this issue here for you in case you want to avoid that (those rebuilds are most likely unnecessary and AFAIK Hydra's build capacity for Darwin is severely lacking). Otherwise you may just close it as well.

**Edit:** Oh, and if something just needs the headers it shouldn't depend on Mesa, see: https://github.com/NixOS/nixpkgs/pull/118479 and https://github.com/NixOS/nixpkgs/issues/44831.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152910
