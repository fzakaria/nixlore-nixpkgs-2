From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: make email optional
Date: Fri, 27 Jan 2023 14:02:30 +0000
Message-ID: <209165.rc1088995188@nixpkgs.nixlore.dev>
In-Reply-To: <209165.rc1062729236@nixpkgs.nixlore.dev>
References: <209165@nixpkgs.nixlore.dev> <209165.rc1062729236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209165#discussion_r1088995188
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
> @@ -20,16 +20,20 @@ let
> [...]
>          echo ${lib.escapeShellArg (lib.showOption prefix)}': If `github` is specified, `githubId` must be too.'
>          # Calling this too often would hit non-authenticated API limits, but this
>          # shouldn't happen since such errors will get fixed rather quickly
>          info=$(curl -sS https://api.github.com/users/${checkedAttrs.github})
>          id=$(jq -r '.id' <<< "$info")
>          echo "The GitHub ID for GitHub user ${checkedAttrs.github} is $id:"
>          echo -e "    githubId = $id;\n"
> +      '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null) ''

Turns out there's only one person without an associated GitHub account:
```nix
nix-repl> :p builtins.filter (attr: ! attr ? github) (builtins.attrValues (import maintainers/maintainer-list.nix))                      
[
  { email = "davide.peressoni@tuta.io"; githubId = 3186857; matrix = "@dpd-:matrix.org"; name = "Davide Peressoni"; }
  { email = "loveisgrief@tuta.io"; keys = [ { fingerprint = "9847 4F48 18C6 4E0A F0C5  3529 E96D 1EDF A053 45EB"; } ]; name = "LoveIsGrief"; }
]
```

And that looks like it might be a mistake when @LoveIsGrief added themselves in https://github.com/NixOS/nixpkgs/pull/209769 (there is an obviously associated GitHub account)

While this makes this check here more strict, it wouldn't be a problem because of that
