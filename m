From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam incorrectly inherits VK_ICD_FILENAMES
Date: Thu, 10 Jun 2021 01:03:57 +0000
Message-ID: <126428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126428
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default VK_ICD_FILENAMES ordering is mesa drivers, then nvidia, then amd.

The issue is that this causes issues for some users who have dedicated GPUs, and the wrong icd will be picked up. This can cause terrible performance, as it's likely that the wrong graphics device 

NixOS modules should have enough information to order the VK_ICD_FILENAMES in an order which makes sense for users. 

topic split from #108598

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126428
