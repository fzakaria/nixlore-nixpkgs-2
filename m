From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.expecttest: init at 0.1.3
Date: Tue, 15 Feb 2022 21:04:48 +0000
Message-ID: <160197.rc807313891@nixpkgs.nixlore.dev>
In-Reply-To: <160197.patch.da2b767621fd@nixpkgs.nixlore.dev>
References: <160197@nixpkgs.nixlore.dev> <160197.patch.da2b767621fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160197#discussion_r807313891
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "sha256:051bffhfii5vqhfpgvcl5hkbj7c24p4j93hggmhf5k92rfdcd16i";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  checkInputs = [ hypothesis ];
> +
> +  checkPhase = "${python.interpreter} test_expecttest.py";

Could you please check if the tests could be run with `pytestCheckHook`?

E.g., 

```text
  checkInputs = [
    pytestCheckHook
  ];

  pytestFlagsArray = [
    "test_expecttest.py"
  ];
```
