From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: Add test reference, update script
Date: Wed, 04 Nov 2020 18:11:21 +0000
Message-ID: <102817.rc517537574@nixpkgs.nixlore.dev>
In-Reply-To: <102817.patch.fb396b7ea5fd@nixpkgs.nixlore.dev>
References: <102817@nixpkgs.nixlore.dev> <102817.patch.fb396b7ea5fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102817#discussion_r517537574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
> @@ -24,6 +27,37 @@ let
> [...]
> +              gnused
> +              nix
> +              nixfmt
> +            ]
> +          }
> +          oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
> +          latestTag="$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs --sort='version:refname' --tags ${repo} '*.*.*' | tail --lines=1 | cut --delimiter='/' --fields=3)"
> +          if [ ! "$oldVersion" = "$latestTag" ]; then

```suggestion
          if [ "$oldVersion" != "$latestTag" ]; then
```
