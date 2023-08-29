From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Tue, 29 Aug 2023 14:30:41 +0000
Message-ID: <250885.rc1308928945@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1308928945
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -158,6 +158,11 @@ in rec {
>          (onFullSupported "nixpkgs.emacs")
>          (onFullSupported "nixpkgs.jdk")
>          ["nixpkgs.tarball"]
> +
> +        # Ensure that nixpkgs-check-by-name is available in all release channels and nixos-unstable,
> +        # so that a pre-built version can be used in CI for PR's on the corresponding development branches.
> +        # See ../pkgs/test/nixpkgs-check-by-name/README.md
> +        ["nixpkgs.tests.nixpkgs-check-by-name.x86_64-linux"]

```suggestion
        (onSystems ["x86_64-linux"] "nixpkgs.tests.nixpkgs-check-by-name")
```
