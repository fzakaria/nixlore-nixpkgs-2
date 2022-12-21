From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/git: move include/includeIf to bottom, allow adding subcontent for includes via _content
Date: Wed, 21 Dec 2022 00:02:17 +0000
Message-ID: <207060.rc1053859245@nixpkgs.nixlore.dev>
In-Reply-To: <207060.patch.0a6611ddabbd@nixpkgs.nixlore.dev>
References: <207060@nixpkgs.nixlore.dev> <207060.patch.0a6611ddabbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207060#discussion_r1053859245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -49,7 +49,16 @@ in
> [...]
> +          flatGit = f: flatten (mapAttrsToList (type: s: mapAttrsToList (key: value: { "${type}"."${key}" = (removeAttrs value [ "_content" ]); } // (if value ? "_content" then value._content else {})) s) f);
> +        in
> +          (
> +            generators.toGitINI (filterAttrs (type: _: type != "include" && type != "includeIf") cfg.config)
> +            ) + "\n" +
> +          (
> +            concatMapStringsSep "\n" generators.toGitINI (flatGit (filterAttrs (type: _: type == "include" || type == "includeIf") cfg.config))
> +            );

```suggestion
          (generators.toGitINI (filterAttrs (type: _: type != "include" && type != "includeIf") cfg.config)) + "\n" +
          (concatMapStringsSep "\n" generators.toGitINI (flatGit (filterAttrs (type: _: type == "include" || type == "includeIf") cfg.config)));
```
or
```suggestion
          (
            generators.toGitINI (filterAttrs (type: _: type != "include" && type != "includeIf") cfg.config)
          ) + "\n" +
          (
            concatMapStringsSep "\n" generators.toGitINI (flatGit (filterAttrs (type: _: type == "include" || type == "includeIf") cfg.config))
          );
```

also I think we need a comment or more here otherwise the next person will have a hard time understanding this
