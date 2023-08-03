From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Thu, 03 Aug 2023 17:18:02 +0000
Message-ID: <231940.rc1283499763@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1283499763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
> @@ -0,0 +1,174 @@
> [...]
> +  # This is only relevant for _memoize - ie when you're writing or troubleshooting
> +  # a module system application that uses _memoize to memoize things.
> +  #
> +  # Default values and unset values are omitted so that future additions to the
> +  # key are usable with _memoize implementations that are not aware of them,
> +  # as long as these additions are unused.
> +  inputsSet = lib.filterAttrs
> +    (_: v: v != v.isDefined && v.highestPrio < optDefaultPrio)

This condition needs a bit of work, `v != v.isDefined` seems wrong (detected by @roberth himself!)
