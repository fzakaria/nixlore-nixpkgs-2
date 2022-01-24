From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 15:10:00 +0000
Message-ID: <156503.rc790837450@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790768951@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790768951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790837450
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -283,4 +289,13 @@ rec {
> 
>    unknownModule = "<unknown-file>";
> 
> +  /* Workaround for https://github.com/NixOS/nixpkgs/issues/146882
> +     This will be removed without notice; thanks for understanding.
> +  */
> +  tmpFixupSubmoduleBoundary = subopts:

Added https://github.com/NixOS/nixpkgs/pull/156533. I'll inline this definition with a similar comment referencing that PR. That way, we don't temporarily increase tech debt. I'd like to merge this soon, as it's most useful right now while people upgrade their unstable-based systems.
