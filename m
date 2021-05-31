From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: init at 0.1.2
Date: Mon, 31 May 2021 10:25:56 +0000
Message-ID: <124436.rc642386673@nixpkgs.nixlore.dev>
In-Reply-To: <124436.patch.43031a05d2e2@nixpkgs.nixlore.dev>
References: <124436@nixpkgs.nixlore.dev> <124436.patch.43031a05d2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124436#discussion_r642386673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/charge-lnd/default.nix b/pkgs/applications/blockchains/charge-lnd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    protobuf
> +    six
> +    termcolor
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/doc
> +    cp README.md charge.config.example $out/share/doc

```suggestion
    mkdir -p $out/share/doc/charge-lnd
    cp README.md charge.config.example $out/share/doc/charge-lnd
```

Otherwise we get problems when merging the package in a user environment.
