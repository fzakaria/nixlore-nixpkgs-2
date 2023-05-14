From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_replace_`lib/${python.libPrefix}/site?= =?utf-8?q?-packages`_with_its_sh=E2=80=A6?=
Date: Sun, 14 May 2023 18:21:08 +0000
Message-ID: <222817.c1546967771@nixpkgs.nixlore.dev>
In-Reply-To: <222817@nixpkgs.nixlore.dev>
References: <222817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222817#issuecomment-1546967771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilds are triggered because changes like the following where the quote must be moved:

```diff
-eapth="$out/lib/${python.libPrefix}"/site-packages/easy-install.pth
+eapth="$out/${python.sitePackages}/easy-install.pth"
```
