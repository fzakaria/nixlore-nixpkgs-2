From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 17:35:38 +0000
Message-ID: <224479.rc1220059160@nixpkgs.nixlore.dev>
In-Reply-To: <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev> <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#discussion_r1220059160
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,37 @@ builders-use-substitutes = true
> [...]
> +    "${modulesPath}/profiles/macos-builder.nix"
> +    # Other modules
> +  ];
> +
> +  services.macos-builder = {
> +    enable = true; # Run the builder
> +    services.macos-builder.diskSize = 50 * 1024; # 50 GB instead of 20
> +    services.macos-builder.memorySize = 8 * 1024; # 8 GB instead of 3

```suggestion
    services.macos-builder.diskSize = 50 * 1024; # 50 GB
    services.macos-builder.memorySize = 8 * 1024; # 8 GB
```

Those would just bitrot when we change the defaults.

Oh and that should be `virtualisation.*`.
