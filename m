From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Mon, 04 Dec 2023 21:37:25 +0000
Message-ID: <234287.rc1414532670@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.987595f86be7@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.987595f86be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1414532670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pbincli/default.nix b/pkgs/tools/misc/pbincli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "pbincli" ];
> +
> +  passthru.tests = {
> +    binaryWorks = runCommand "${pname}-binary-test" {} ''
> +      export PATH=${pbincli}/bin:$PATH

```suggestion
    binaryWorks = runCommand "${pname}-binary-test" {
      nativeBuildInputs = [ pbincli ];
    } ''
```
