From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sat, 21 Oct 2023 13:49:00 +0000
Message-ID: <176950.rc1367732910@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1212184014@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1212184014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1367732910
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab-fetch-private.nix b/nixos/tests/gitlab-fetch-private.nix
> @@ -0,0 +1,374 @@
> [...]
> +
> +      # The fetchers don't honor the OS trusted CAs as this would be impure.
> +      # To make it accept our custom (self-signed) CA, it must be added to cacert.
> +      #
> +      # Fetch as if the repo was public. This must fail.
> +      fetchAsPublic = pkgs.writeText "fetch-as-public.nix" ''
> +        let
> +          pkgs = import <nixpkgs> {};

I tried to implement your suggestion, but got "path ... is not valid" errors. Could you give me more hints what to do? My current attempt is in branch https://github.com/panicgh/nixpkgs/commits/fetchgitlab-netrc-failed_attempt
