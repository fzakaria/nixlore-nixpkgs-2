From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vul: init at unstable-2020-02-15
Date: Mon, 21 Jun 2021 08:49:48 +0000
Message-ID: <127600.rc655191410@nixpkgs.nixlore.dev>
In-Reply-To: <127600.patch.ee072f6b59fb@nixpkgs.nixlore.dev>
References: <127600@nixpkgs.nixlore.dev> <127600.patch.ee072f6b59fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127600#discussion_r655191410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vul/default.nix b/pkgs/applications/misc/vul/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  doCheck = true;
> +
> +  # Tell Shellcheck to ignore a specific redundancy error
> +  SHELLCHECK_OPTS = "-e SC2181";
> +  checkInputs = [ pkgs.shellcheck ];

```suggestion
  checkInputs = [ shellcheck ];
```

Does it do anything else except running shellcheck? If not than it can also be removed because we are not testing the integrity and just doing some linting.
