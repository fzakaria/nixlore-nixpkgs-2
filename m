From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rancid: init at 3.13
Date: Fri, 17 Nov 2023 19:20:54 +0000
Message-ID: <196722.rc1397771941@nixpkgs.nixlore.dev>
In-Reply-To: <196722.rc1397152574@nixpkgs.nixlore.dev>
References: <196722@nixpkgs.nixlore.dev> <196722.rc1397152574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196722#discussion_r1397771941
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rancid/package.nix b/pkgs/by-name/ra/rancid/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +}:
> +
> +# we cannot use resholvePackage yet - the scripts are too hairy
> +
> +let
> +  inherit (lib) concatStringsSep makeBinPath mapAttrsToList replaceStrings;
> +
> +  # The installer executes ping to figure out how to call it and then sets the

There are no wrapped SUID binaries in the sandbox, so executing ping will fail. It is not for the installed program as also mentioned in the comment. If we are running on !NixOS, there is no `/run/wrappers/bin/ping`.
