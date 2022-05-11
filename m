From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 22:08:46 +0000
Message-ID: <172563.rc870792392@nixpkgs.nixlore.dev>
In-Reply-To: <172563.patch.03651228c4bc@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev> <172563.patch.03651228c4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#discussion_r870792392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/package-tests/prisma.nix b/pkgs/development/node-packages/package-tests/prisma.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +let
> +  inherit (prisma) packageName;
> +  prismaMajorVersion = lib.versions.majorMinor(prisma.version);
> +  enginesMajorVersion = lib.versions.majorMinor(pkgs.prisma-engines.version);
> +in
> +
> +runCommand "${packageName}-tests" { meta.timeout = 60; }

```suggestion
runCommand "${packageName}-tests" {
  nativeBuildInputs = [ prisma sqlite-interactive ];
  meta.timeout = 60;
}
```
