From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Mon, 12 Dec 2022 13:42:17 +0000
Message-ID: <198963.rc1045842295@nixpkgs.nixlore.dev>
In-Reply-To: <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1045842295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    substituteInPlace lang/Makefile --replace "/usr/bin/env " ""
> +    substituteInPlace lang/fuzz/Makefile --replace "/usr/bin/env " ""
> +    substituteInPlace lang/types/Makefile \
> +      --replace "/usr/bin/env " "" \
> +      --replace "unset GOCACHE && " ""
> +    substituteInPlace misc/mkosi/Makefile --replace "/usr/bin/env " ""
> +    substituteInPlace test/Makefile --replace "/usr/bin/env " ""
> +    patchShebangs misc/header.sh

```suggestion
    for file in Makefile **/Makefile; do
      substituteInPlace $file --replace "/usr/bin/env " ""
    done
    
    substituteInPlace lang/types/Makefile \
      --replace "unset GOCACHE && " ""
    patchShebangs misc/header.sh
```
