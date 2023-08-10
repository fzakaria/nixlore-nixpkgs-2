From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Thu, 10 Aug 2023 18:22:21 +0000
Message-ID: <247424.rc1290520548@nixpkgs.nixlore.dev>
In-Reply-To: <247424.rc1290475233@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev> <247424.rc1290475233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1290520548
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,23 @@
> [...]
> +  02. `stdenv`;
> +  03. builders (`buildPythonPackage`, `mkDerivation`, `buildGoModule`);
> +  04. fetchers (`fetchurl`, `fetchpatch`, `fetchFromGitHub`);
> +  05. `buildPackages`;
> +  06. all the remaining arguments (i.e. those that don't fit the other items);
> +  07. options (`extraModules`, `disabledProtocols ? [ "tcp"  "udp" ]`);
> +  08. Boolean flags (`enableSDL`);
> +  09. testers (`nixosTests`, `testers`);

I don't think so. Yes, afaicr this section is usually populated with self-inserts and self-references; however,

1. Testers like this can possibly include other packages as well
2. The package can self-insert itself by other reasons besides testers.

So, the package itself should be treated as a regular element of the attribute set (usually falling on the item 6).
