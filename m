From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncinotify: init at 4.0.1
Date: Thu, 25 May 2023 20:03:48 +0000
Message-ID: <228295.rc1205955158@nixpkgs.nixlore.dev>
In-Reply-To: <228295.patch.025d3fe5a5bd@nixpkgs.nixlore.dev>
References: <228295@nixpkgs.nixlore.dev> <228295.patch.025d3fe5a5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228295#discussion_r1205955158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncinotify/default.nix b/pkgs/development/python-modules/asyncinotify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "Taywee";
> +    repo = "asyncinotify";
> +    rev = "v${version}";
> +    hash = "sha256-DMRuj16KjO+0uAB33UCVPdUiQGzri1b/z9KVqQYp2Po=";
> +  };
> +
> +  checkPhase = ''
> +    ${python.interpreter} ${src}/test.py

Missing pythonImportsCheck

```suggestion
    ${python.pythonForBuild.interpreter} ${src}/test.py
```
