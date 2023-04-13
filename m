From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 13 Apr 2023 00:20:06 +0000
Message-ID: <222981.rc1164795141@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1164795141
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,117 @@
> [...]
> +    # Intersection between two sets of files
> +    intersect
> +
> +      # All files tracked by the git root in the parent
> +      (gitTracked ../.)
> +
> +      # Remove all files in "manual" directories
> +      (lib.flip difference (directoryFilter "manual" ./.)

Should we have a `difference` with a flipped order?  The thing to subtract is often smaller than the thing you want to subtract from (as here), so that would be convenient. But what should the name then be?
