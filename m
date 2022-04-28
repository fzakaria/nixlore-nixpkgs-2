From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnumake:_move_$out/include/gnumake.h_to_dev_out?= =?utf-8?q?put,_remove_default_in=E2=80=A6?=
Date: Thu, 28 Apr 2022 09:41:55 +0000
Message-ID: <170712.c1111983647@nixpkgs.nixlore.dev>
In-Reply-To: <170712@nixpkgs.nixlore.dev>
References: <170712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170712#issuecomment-1111983647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what triggered this change

I wanted to get rid of the include directory from my home-manager config.

> why does make care about include directories in the first place

I don't know.

---

The patch needed to be expanded because otherwise we have a dependency inside of the make binary to the dev output and nix did not like this. ``INCLUDEDIR`` was ``$out/include`` or maybe better explained ``${gnumake}/include``.
