From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 04:46:11 +0000
Message-ID: <260344.rc1354075953@nixpkgs.nixlore.dev>
In-Reply-To: <260344.r1669900204@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.r1669900204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354075953
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/incus/default.nix b/pkgs/tools/admin/incus/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      "TestValidateConfig"
> +      "TestConvertNetworkConfig"
> +      "TestConvertStorageConfig"
> +      "TestSnapshotCommon"
> +      "TestContainerTestSuite"
> +    ];
> +  in ''
> +    # Disable tests requiring local operations

comments inside of smart strings like this is an antipattern, because changing them requires a rebuild, if you move it outside of this, that would no longer be the case.
```suggestion
  # Disable tests requiring local operations
  in ''
```
