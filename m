From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers: add writeRust and deduplicate binary stripping
Date: Mon, 11 Jan 2021 21:20:40 +0000
Message-ID: <109050.rc555346917@nixpkgs.nixlore.dev>
In-Reply-To: <109050.patch.c6ff4f7143fc@nixpkgs.nixlore.dev>
References: <109050@nixpkgs.nixlore.dev> <109050.patch.c6ff4f7143fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109050#discussion_r555346917
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -76,6 +76,8 @@ rec {
>        contentPath = content;
>      }) ''
>        ${compileScript}
> +      ${ lib.optionalString strip
> +         "${pkgs.binutils-unwrapped}/bin/strip --strip-unneeded $out" }

```suggestion
      ${optionalString strip "${pkgs.binutils-unwrapped}/bin/strip --strip-unneeded $out"}
```
