From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 24 Aug 2023 05:16:41 +0000
Message-ID: <237439.rc1303812940@nixpkgs.nixlore.dev>
In-Reply-To: <237439.r1592784087@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.r1592784087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1303812940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/check-references/README.md b/pkgs/test/by-name/check-references/README.md
> @@ -0,0 +1,3 @@
> +Usage: nix-reference-check [FILES]
> +
> +Checks that all given Nix files don't transitively and statically refer to files outside their own directory

```suggestion
Checks that all given Nix files don't transitively and statically refer to files outside the directory which contains them.

Dynamic references, produced by using `+` to concatenate a path with a string, are not checked.  For example, this tool will not prevent:

  import (./. + "/../../../default.nix")
```
