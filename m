From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 18 Jun 2023 20:36:08 +0000
Message-ID: <225503.rc1233373685@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.0dfda31778fe@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.0dfda31778fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1233373685
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
> @@ -81,3 +81,83 @@ a message like
> [...]
> +  grep -IRS 'exec ' "$scripts" | cut -d: -f2 | sort -u | less -S
> +  ```
> +  - calls to `perl`, `java` (both by multiple packages), `/bin/sh5`, `/bin/bsh`
> +  - `sh5`, `bsh` are activated by `RUNNING_{B,K}SH` and can be ignored
> +
> +- `@INC` manipulation by perl scripts:
> +  ```
> +  grep -IRS '@INC' "$scripts" | less -S

This is out of date since the creation of `TEXMFROOT` including the `tlpkg` folder, so I'll have to review this section before merging.
