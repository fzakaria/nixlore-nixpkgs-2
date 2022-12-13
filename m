From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 13 Dec 2022 12:38:01 +0000
Message-ID: <198963.rc1047102501@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1045842295@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1045842295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1047102501
X-GitHub-Login: urandom2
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

this does not actually work, `**/Makefile` only matches `Makefile`; I have opted to use `find` instead
