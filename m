From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Thu, 17 Aug 2023 19:19:40 +0000
Message-ID: <247550.rc1297640108@nixpkgs.nixlore.dev>
In-Reply-To: <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1297640108
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,140 @@
> [...]
> +, hasManpages ? false
> +, hasRunfiles ? false
> +, hasTlpkg ? false
> +, ...
> +}@args:
> +
> +let
> +  meta = { license = map (x: lib.licenses.${x}) licenses; };

```suggestion
, license ? [ ]
, hasHyphens ? false
, hasManpages ? false
, hasRunfiles ? false
, hasTlpkg ? false
, ...
}@args:

let
  meta = { license = map (x: lib.licenses.${x}) license; };
```
