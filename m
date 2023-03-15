From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 09:59:01 +0000
Message-ID: <218587.rc1136802059@nixpkgs.nixlore.dev>
In-Reply-To: <218587.r1341041048@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.r1341041048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1136802059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/draftjs_exporter/default.nix b/pkgs/development/python-modules/draftjs_exporter/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  checkInputs = passthru.optional-dependencies.lxml ++ passthru.optional-dependencies.html5lib;
> +
> +  checkPhase = ''
> +    # 2 tests in this file randomly fail because they depend on the order of
> +    # HTML attributes
> +    rm tests/test_exports.py
> +
> +    ${python3.interpreter} -m unittest discover

```suggestion
    ${python.interpreter} -m unittest discover
```
