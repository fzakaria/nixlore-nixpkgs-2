From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: merge `/bin` into `/usr`
Date: Wed, 03 Aug 2022 17:41:14 +0000
Message-ID: <185040.rc936968548@nixpkgs.nixlore.dev>
In-Reply-To: <185040.rc936963792@nixpkgs.nixlore.dev>
References: <185040@nixpkgs.nixlore.dev> <185040.rc936963792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040#discussion_r936968548
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -57,7 +57,8 @@ There are some snippets NixOS enables by default because disabling them would
>  most likely break your system. This section lists a few of them and what they
>  do:
>  
> -- `binsh` creates `/bin/sh` which points to the runtime shell
> +- `usrbin` creates `/usr/bin/env` and `/bin/sh` (which points to the runtime

An alternative might be to rename the activation script to `impurePaths` or something. Saying "we create `/usr/bin/sh` which, by the way, ends up in `/bin/sh`" feels very backwards to me (but this is closely tied to the discussion below this one).
