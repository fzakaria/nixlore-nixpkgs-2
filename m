From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:36:10 +0000
Message-ID: <137838.rc708731613@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.0379ff190e3a@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.0379ff190e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708731613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  checkPhase = ''
> +    substituteInPlace glanceclient/tests/unit/v1/test_shell.py \
> +      --replace "/bin/echo" "${coreutils}/bin/echo"
> +
> +    stestr run
> +
> +    $out/bin/glance --version | grep ${version} > /dev/null

I don't think it is worth to add those to all tools. Missing clients are only detected at runtime and the import check should be almost equivalent if good practices are used upstream and is enforced by tooling.
