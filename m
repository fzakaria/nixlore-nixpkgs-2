From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repro-get: init at 0.2.1
Date: Wed, 28 Dec 2022 00:02:52 +0000
Message-ID: <207988.rc1057983521@nixpkgs.nixlore.dev>
In-Reply-To: <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
References: <207988@nixpkgs.nixlore.dev> <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207988#discussion_r1057983521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/repro-get/default.nix b/pkgs/tools/package-management/repro-get/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      nativeBuildInputs = old.nativeBuildInputs ++ [ cacert ];
> +    });
> +    version = testers.testVersion {
> +      package = repro-get;
> +      command = "HOME=$(mktemp -d) repro-get -v";
> +      version = "${version}";

```suggestion
      inherit version;
```
