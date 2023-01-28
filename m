From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Sat, 28 Jan 2023 09:30:35 +0000
Message-ID: <181518.rc1089699446@nixpkgs.nixlore.dev>
In-Reply-To: <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev> <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#discussion_r1089699446
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -4,59 +4,69 @@
> [...]
> +    preCheck = ''
> +      rm tox.ini
> +    '';
>  
> -  pythonImportsCheck = [
> -    "hypothesis"
> -  ];
> +    passthru.tests.hypothesisWithTests = self.overrideAttrs (_: {

```suggestion
    passthru.tests.hypothesisWithTests = hypothesis.overrideAttrs (_: {
```

and import it in the top.

That should allow getting rid of the whole `let self = ...; in self` construct.
