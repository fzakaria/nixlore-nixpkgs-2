From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:38:23 +0000
Message-ID: <96624.rc483211150@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483211150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  checkPhase = ''
> +    export UPPER_CONSTRAINTS_FILE="${upper-constraints}"
> +    tox
> +  '';
> +
> +  # Circular dependencies on oslotest, see https://bugs.launchpad.net/oslo.config/+bug/1893978
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
