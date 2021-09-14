From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:41:29 +0000
Message-ID: <137838.rc708733653@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708733653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    mkdir -p bin
> +    export PATH="$PWD/bin:$PATH"
> +    printf '#!/bin/sh\nexec python -m tempest.cmd.main "$@"\n' > bin/tempest
> +    printf '#!/bin/sh\nexec python -m tempest.cmd.subunit_describe_calls "$@"\n' > bin/subunit-describe-calls

Please use patchShebang on those scripts or bash directly in the shebang line. Also replace python with ${python.interpreter}.
