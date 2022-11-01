From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 01 Nov 2022 22:34:12 +0000
Message-ID: <198963.rc1010963991@nixpkgs.nixlore.dev>
In-Reply-To: <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.patch.bb0323856c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1010963991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  preBuild = ''
> +    substituteInPlace Makefile --replace "/usr/bin/env bash" ${runtimeShell}
> +    substituteInPlace lang/Makefile --replace "/usr/bin/env bash" ${runtimeShell}
> +    substituteInPlace lang/types/Makefile --replace "/usr/bin/env bash" ${runtimeShell}
> +    substituteInPlace lang/types/Makefile --replace "unset GOCACHE && " ""
> +    substituteInPlace misc/header.sh --replace "/bin/bash" ${runtimeShell}
> +    make lang funcgen

```suggestion
  '';

  preBuild = ''
    make lang funcgen
```
