From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Thu, 10 Aug 2023 18:03:18 +0000
Message-ID: <247424.rc1290499695@nixpkgs.nixlore.dev>
In-Reply-To: <247424.rc1290469449@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev> <247424.rc1290469449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1290499695
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,23 @@
> [...]
> +  04. fetchers (`fetchurl`, `fetchpatch`, `fetchFromGitHub`);
> +  05. `buildPackages`;
> +  06. all the remaining arguments (i.e. those that don't fit the other items);
> +  07. options (`extraModules`, `disabledProtocols ? [ "tcp"  "udp" ]`);
> +  08. Boolean flags (`enableSDL`);
> +  09. testers (`nixosTests`, `testers`);
> +  10. updaters (`gitUpdater`, `gitUnstableUpdater`);
> +  11. Darwin-related arguments (`darwin`, `Metal`, `IOKit`).

This is more because of tradition. They always appeared last, sometimes with a comment like `# Darwin dependencies` and with a `inherit (darwin. . . .) . . .` in top-level.

I believe this is good, because they are dealt only when some specific Darwin quirk comes into the picture.

Keeping Darwin dependencies in a dedicated block helps when someone proposes a Darwin-specific change.
