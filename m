From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Tue, 29 Nov 2022 14:03:13 +0000
Message-ID: <198269.rc1034793652@nixpkgs.nixlore.dev>
In-Reply-To: <198269.patch.37c12cbd33fb@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev> <198269.patch.37c12cbd33fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#discussion_r1034793652
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-twirp_typescript/default.nix b/pkgs/development/tools/protoc-gen-twirp_typescript/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -    rev = "97fd63e543beb2d9f6a90ff894981affe0f2faf1";
> +    rev = "${version}";
>      sha256 = "sha256-LfF/n96LwRX8aoPHzCRI/QbDmZR9yMhE5yGhFAqa8nA=";
>    };
>  
> -  vendorSha256 = "sha256-WISWuq1neVX4xQkoamc6FznZahOQHwgkYmERJF40OFQ=";
> -
> -  subPackages = [ "." ];

Please keep `subPackages = [ "." ];`, since otherwise the example https://github.com/larrymyers/protoc-gen-twirp_typescript/tree/master/example/cmd/haberdasher will be put into the bin-output:

```
results/protoc-gen-twirp_typescript/
└── bin
    ├── haberdasher
    └── protoc-gen-twirp_typescript
```
