From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"webkitgtk:_2.34.6_=E2=86=92_2.36.0"?=
Date: Mon, 25 Apr 2022 09:44:10 +0000
Message-ID: <170070.c1108336814@nixpkgs.nixlore.dev>
In-Reply-To: <170070@nixpkgs.nixlore.dev>
References: <170070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170070#issuecomment-1108336814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't break stuff on the stable branch.

Agreed, but we cannot just leave webkitgtk insecure since it is used in untrusted contexts (e.g. web browsers).

1. So we would either need to set

`environment.variables.WEBKIT_DISABLE_COMPOSITING_MODE = "1";`

in some NixOS module,

2. Pass the variable to all apps using webkitgtk (see e.g. [PR that disabled the HW-accelerated compositing in Evolution e-mail client](https://github.com/NixOS/nixpkgs/pull/169170).

3. Re-introduce the insecure webkitgtk and have packages that work with HTML that breaks the compositing use that.
