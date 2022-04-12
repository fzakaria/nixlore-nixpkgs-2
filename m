From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 05:37:41 +0000
Message-ID: <166879.c1096091494@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1096091494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for future reference:

```
git fetch https://github.com/a-m-joseph/nixpkgs fail-if-unpatched-configure-with-buggy-vendored-libtool
git cherry-pick 20733ebed57
```

This will add code to `pkgs/stdenv/generic/setup.sh` which will abort a build if it discovers an unpatched `./configure` which vendors the buggy (pre-2.4.7) `libtool.m4`.
