From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 04 Sep 2022 03:15:24 +0000
Message-ID: <189539.rc962233545@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962185458@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962185458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962233545
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/get-deps.py b/pkgs/build-support/node/build-npm-package/hooks/get-deps.py
> @@ -0,0 +1,14 @@
> +from glob import glob

And here's this script implemented as a `jq` filter, for reference:
```
if .packages != null then .packages | keys | map(select(. != "")) | join("\n") else .dependencies | keys | map("node_modules/" + .) | join("\n") end
```
