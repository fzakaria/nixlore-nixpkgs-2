From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Thu, 10 Aug 2023 17:42:30 +0000
Message-ID: <247424.rc1290475233@nixpkgs.nixlore.dev>
In-Reply-To: <247424@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1290475233
X-GitHub-Login: figsoda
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

A common pattern in tests is
```nix
testers.testVersion {
  package = <attribute>;
}
```
Since a lot of builders still doesn't support the `finalAttrs` pattern, `<attribute>` would need to be added to the inputs, maybe attributes like this should be added to this section as well?
