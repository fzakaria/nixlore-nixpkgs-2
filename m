From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS: add `system.checks`
Date: Thu, 11 May 2023 19:14:22 +0000
Message-ID: <231316.rc1191591984@nixpkgs.nixlore.dev>
In-Reply-To: <231316.rc1191529115@nixpkgs.nixlore.dev>
References: <231316@nixpkgs.nixlore.dev> <231316.rc1191529115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231316#discussion_r1191591984
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -363,14 +378,18 @@ in
>            fi
>          '';
>  
> -    system.systemBuilderArgs = lib.optionalAttrs (config.system.forbiddenDependenciesRegex != "") {
> +    system.systemBuilderArgs = {
> +      passedChecks = concatStringsSep " " config.system.checks;

Nowhere. I've added this comment just now

```
      # Not actually used in the builder. `passedChecks` is just here to create
      # the build dependencies. Checks are similar to build dependencies in the
      # sense that if they fail, the system build fails. However, checks do not
      # produce any output of value, so they are not used by the system builder.
```

I swear that the text alignment is by accident.
