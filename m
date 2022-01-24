From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 15:18:43 +0000
Message-ID: <156503.rc790846160@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790768951@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790768951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790846160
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

Not inlined but moved to a local let binding, achieving the same goal of making this non-public and non-reusable.
