From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Tue, 21 Mar 2023 16:40:16 +0000
Message-ID: <181518.rc1143697315@nixpkgs.nixlore.dev>
In-Reply-To: <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev> <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#discussion_r1143697315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -17,76 +16,86 @@
> [...]
> +      "hypothesis"
> +    ];
>  
> -  pythonImportsCheck = [
> -    "hypothesis"
> -  ];
> +    passthru.tests.hypothesisWithTests = self.overrideAttrs (_: {
> +      doInstallCheck = true;

```suggestion
      doCheck = true;
```
