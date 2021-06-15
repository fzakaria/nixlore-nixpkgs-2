From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:32:02 +0000
Message-ID: <126531.rc651363933@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651363933
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +        description = "Vikunja Service";
> +        home = cfg.stateDir;
> +        createHome = true;
> +        useDefaultShell = true;
> +        group = "vikunja";
> +        isSystemUser = true;
> +      };
> +    };

A few discussion points:
- Would it be possible to avoid allocating a user ahead of time and use [DynamicUser](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md) instead?
- Since you are using `useDefaultShell` I have a sneaking suspicion you intend sysadmins to run commands as the `vikunja` user, but you haven't documented this anywhere. Can you please clarify why you set `useDefaultShell`?
- If you can't use `DynamicUser` then I would ask that you do not set `createHome = true;` because it is generally a bad idea. Read [this](https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827) to see why I think that.
- Generally if there is a `user` option I like to see a `group` option as well.
