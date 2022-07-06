From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Wed, 06 Jul 2022 01:22:27 +0000
Message-ID: <179772.rc914326819@nixpkgs.nixlore.dev>
In-Reply-To: <179772.rc911965312@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.rc911965312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r914326819
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +        re-deployments if the flake repository changes but the
> +        specific system configuration does not change.
> +      '';
> +    };
> +  };
> +
> +  config = {
> +    system.configurationRevision = mkIf (sourceInfo ? rev) sourceInfo.rev;

The intention of setting it to `dirty`, to my understanding, is to help identify the state of the configuration better. To answer this question well, I checked the relevant code, and have two proposals:

1. We can do it for all supported VCSes, not just git. For instance, mercurial is also supported (albeit immature). This is partly due to [only git getting special handling while examining local paths](https://github.com/NixOS/nix/blob/f6531851072308139b6cf15151137a1808846ba0/src/libexpr/flake/flakeref.cc#L157), and we may improve that too to enable support for other VCSes. This also implies a standardized, fine-grained specification of source information, as will be discussed in NixOS/nix#6747.

2. To further tell differences among `dirty` configurations, we can fetch the latest update time of a repository and set something like `dirty-<timestamp>`. The latest update time can be defined as the most recent modification time of all files in the repository.
