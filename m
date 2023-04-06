From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 22:20:01 +0000
Message-ID: <222266.rc1160303030@nixpkgs.nixlore.dev>
In-Reply-To: <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160303030
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  # requires files not in PyPI tarball
> +  disabledTests = [
> +    "TestDocVersions"
> +    "TestHelps"
> +    "TestUpgrade"
> +  ];

```suggestion
  disabledTests = [
    # requires files not in PyPI tarball
    "TestDocVersions"
    "TestHelps"
    # requires running "pip install"
    "TestUpgrade"
  ];
```

I think this comment needs updating now that another test class has been disabled

I think this should be last change and I'll merge tonight assuming OfBorg looks green (and I'll probably test aarch64-darwin myself if it's the only build not finished by then)
