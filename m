From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 27 Sep 2022 14:02:01 +0000
Message-ID: <177272.rc981289484@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981289484
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -113,6 +111,42 @@ let
> [...]
> +      # Check all pattern combinations that always apply
> +      checkPatternBasic = pattern:
> +        pattern == "*.*" ||
> +        pattern == "${pkgName}.*" ||
> +        pattern == "${pkgName}.${warning.kind}" ||
> +        pattern == "*.${warning.kind}";
> +      # Check pattern combinations that only apply when the warning has a name
> +      checkPatternName = pattern:

```suggestion
      patternMatchesThisWarningByName = pattern:
```
