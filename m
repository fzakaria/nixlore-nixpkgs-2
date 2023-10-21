From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sat, 21 Oct 2023 15:51:44 +0000
Message-ID: <176950.rc1367750671@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1212184014@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1212184014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1367750671
X-GitHub-Login: roberth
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

Could be either
- nix 2.18.0, a bad release
- bug https://github.com/NixOS/nix/issues/9146

I think it's the latter, because `virtualisation.useNixStoreImage = true;` uses `exportReferencesGraph` for image building.
Could you try with `false`?
Performance difference should not be as dramatic anymore since a performance bug in qemu and/or linux (not sure) was solved. Writable store doesn't need it either.
