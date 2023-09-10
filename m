From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: add update script
Date: Sun, 10 Sep 2023 16:51:20 +0000
Message-ID: <245835.rc1320815050@nixpkgs.nixlore.dev>
In-Reply-To: <245835.patch.32371a323f24@nixpkgs.nixlore.dev>
References: <245835@nixpkgs.nixlore.dev> <245835.patch.32371a323f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245835#discussion_r1320815050
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix jq

Just a small thing nixpkgs manual states:
```
Note

An update script will be usually run from the root of the Nixpkgs repository but you should not rely on that. Also note that update.nix executes update scripts in parallel by default so you should avoid running git commit or any other commands that cannot handle that. 
```

becasue you are doing `nixpkg=./.` this dosn't work here, the fix for that would be using the path `git rev-parse --show-toplevel` provides
