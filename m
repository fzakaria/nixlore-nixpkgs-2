From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix failing build
Date: Mon, 07 Aug 2023 17:38:30 +0000
Message-ID: <245913.rc1286199302@nixpkgs.nixlore.dev>
In-Reply-To: <245913.patch.2fd2d5365e73@nixpkgs.nixlore.dev>
References: <245913@nixpkgs.nixlore.dev> <245913.patch.2fd2d5365e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245913#discussion_r1286199302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -1,43 +1,39 @@
> [...]
> -  # don't run tests that try to spin up jenkins, and a few more that are mysteriously broken
> -  checkPhase = ''
> -    py.test jenkinsapi_tests \
> -      -k "not systests and not test_plugins and not test_view"
> -  '';
> +  nativeBuildInputs = [ flit-core pbr ];
> +  propagatedBuildInputs = [ pytz requests six ];
> +  nativeCheckInputs = [ pytestCheckHook mock pytest-mock ];

```suggestion
  nativeBuildInputs = [
    flit-core
    pbr
  ];

  propagatedBuildInputs = [
    pytz
    requests
    six
  ];

  nativeCheckInputs = [
    pytestCheckHook
    mock
    pytest-mock
  ];
```
