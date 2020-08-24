From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 18:25:16 +0000
Message-ID: <96151.rc475811092@nixpkgs.nixlore.dev>
In-Reply-To: <96151.rc475749949@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.rc475749949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475811092
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  disabledTestsExpression = lib.concatMapStringsSep " and " (s: "not " + s) disabledTests;
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m pytest -k "${disabledTestsExpression}"
> +  '';

running the pre and post check hooks only really matters if you expect the derivation to be overriden, and for people to re-use the existing checkPhase, but just add a pre/postCheck.

Since the package knows how to check itself, the usefulness of those hooks are significantly less.

And if you're looking for completeness, then you'll want to add `runHook postCheck` as well.
