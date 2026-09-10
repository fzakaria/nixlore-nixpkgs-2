From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyinfra: 3.9.2 -> 3.11.3, add pyinfra-testing
Date: Thu, 10 Sep 2026 13:42:28 +0000
Message-ID: <549338.rc3979687225@nixpkgs.nixlore.dev>
In-Reply-To: <549338.patch.47d8a4e6f8be@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev> <549338.patch.47d8a4e6f8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338#discussion_r3979687225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910134228.Q1NZT_bAGHte2241FzyFPJEQNhaMhy77ZvBm93HWj2c@z>

> diff --git a/pkgs/development/python-modules/pyinfra-testing/default.nix b/pkgs/development/python-modules/pyinfra-testing/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dependencies = [
> +    freezegun
> +    pyyaml
> +  ];
> +
> +  pythonImportsCheck = [ "pyinfra_testing" ];
> +
> +  # upstream ships no tests in the sdist; its test suite would also need pyinfra itself

```suggestion
  # the test suite needs pyinfra itself which depends on pyinfra-testing
```

we usually want to fetch from the primary source anyhow
