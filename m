From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] toShell*: turn nix data-structures into its shell equivalents
Date: Sat, 27 Nov 2021 05:45:38 +0000
Message-ID: <147551.c980507462@nixpkgs.nixlore.dev>
In-Reply-To: <147551@nixpkgs.nixlore.dev>
References: <147551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147551#issuecomment-980507462
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `eval` mechanism is unnecessarily complicated. Why not simplify to this?

```nix
toShellMap = attrs:
  "(${
    concatStringsSep " " (mapAttrsToList
      (key: val: "[${escapeShellArg key}]=${escapeShellArg val}") attrs)
  })";
```

Usage:

```nix
''
  declare -A myMap=${toShellMap myMap}
''
```
