From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:34:56 +0000
Message-ID: <137838.rc708731190@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.0379ff190e3a@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.0379ff190e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708731190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    testscenarios
> +    ddt
> +    requests-mock
> +  ];
> +
> +  checkPhase = ''
> +    substituteInPlace glanceclient/tests/unit/v1/test_shell.py \
> +      --replace "/bin/echo" "${coreutils}/bin/echo"

Please move this to postPatch.
