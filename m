From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:54:07 +0000
Message-ID: <101139.rc510067316@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.a4019a40b310@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.a4019a40b310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510067316
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -1,16 +1,33 @@
> [...]
> +    ;
> +  inherit (lib)
> +    filter
> +    getAttr
> +    isString
> +    pathExists
> +    split
> +    ;

import list correct

The first file in the commit moves everything from `builtins` to `lib`, see discussion above. We should be consistent.
