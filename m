From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Fri, 03 Sep 2021 19:42:28 +0000
Message-ID: <133166.rc702126382@nixpkgs.nixlore.dev>
In-Reply-To: <133166.patch.bc3bca822a32@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev> <133166.patch.bc3bca822a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#discussion_r702126382
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
> @@ -35,9 +35,12 @@ with lib;
> [...]
>      users.users.rtkit =
> -      { uid = config.ids.uids.rtkit;
> +      {
> +        uid = config.ids.uids.rtkit;
> +        group = "rtkit";
>          description = "RealtimeKit daemon";
>        };
> +    users.groups.rtkit.gid = config.ids.gids.rtkit;

Re https://github.com/NixOS/nixpkgs/pull/133166#discussion_r689806816, you can change this to
```suggestion
    users.groups.rtkit = {};
```

Which will work just as well as the current version of this PR, but without requiring a static gid (so the `rtkit` entry in `ids.nix` can be deleted). This is exactly what NixOS/rfcs#52 is about, to not use static uid/gid's, which this PR goes against in its current state.

But also like, this PR breaks file ownership either way: Previously the files were owned by `nogroup`, but now the service will be run by gid `rtkit` (whether it be dynamically allocated or statically).
