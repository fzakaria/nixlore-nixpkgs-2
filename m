From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/power-management: fix deadlock with post-resume.{target,service}
Date: Thu, 03 Nov 2022 14:28:02 +0000
Message-ID: <199352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199352
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a deadlock where post-resume.target has After=post-resume.service and post-resume.service runs systemctl try-restart post-resume.target the systemctl call cannot complete if post-resume.target was already queued at that time.


cc @NixOS/systemd 
I think this kind of changes should be done systematically to all systemctl calls in systemd services in nixos modules, I can do that if you also think it is a good idea

tested on my system, but the deadlock is not 100% of the time so :shrug:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199352
base-commit: e5691c322f1682cf5c7cafb60e4bb3b0f96939d3
