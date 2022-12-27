From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 27 Dec 2022 20:23:03 +0000
Message-ID: <198963.rc1057897125@nixpkgs.nixlore.dev>
In-Reply-To: <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1057897125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  postPatch = ''
> +    for file in `find -name Makefile -type f`; do
> +      substituteInPlace $file --replace "/usr/bin/env " ""
> +    done
> +
> +    substituteInPlace lang/types/Makefile \
> +      --replace "unset GOCACHE && " ""
> +    patchShebangs misc/header.sh

Something is missing here

```
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: /usr/bin/env: No such file or directory
make: *** [Makefile:144: lang] Error 127
```
