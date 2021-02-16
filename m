From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 12:23:01 +0000
Message-ID: <113244.rc576782826@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576782826
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +        Enable sourcehut - git hosting, continuous integration, mailing list, ticket tracking,
> +        task dispatching, wiki and account management services.
> +      '';
> +    };
> +
> +    services = mkOption {
> +      type = types.nonEmptyListOf (types.enum [ "builds" "dispatch" "git" "hub" "hg" "lists" "man" "meta" "paste" "todo" ]);
> +      default = [ "builds" "dispatch" "git" "hub" "hg" "lists" "man" "meta" "paste" "todo" ];

Maybe a little smaller default?
I don't see a reason why you would want to run git and hg.
How about [ "builds" "dispatch" "git" ]
Just a thought
