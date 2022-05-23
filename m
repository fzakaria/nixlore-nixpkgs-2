From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Mon, 23 May 2022 19:09:41 +0000
Message-ID: <167234.rc879788727@nixpkgs.nixlore.dev>
In-Reply-To: <167234.rc879762200@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.rc879762200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r879788727
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -21,47 +61,30 @@ in buildPythonApplication rec {
> [...]
> -
> -    rm -f "$out/lib/${python.libPrefix}"/site-packages/site.py*
> -
> -    runHook postInstall
> +  preCheck = ''
> +    # HOME must be /tmp rather than mktemp -d in order to skip a specific test
> +    # https://github.com/gramps-project/gramps/pull/1347
> +    export HOME="/tmp"

Ok, maybe I missed it, but it wasn't clear to me. Maybe add a comment about it, so the next person re-enables the tests on a package update?
