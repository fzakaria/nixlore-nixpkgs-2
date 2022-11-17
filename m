From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment: accept path for variables and sessionVariables
Date: Thu, 17 Nov 2022 14:47:11 +0000
Message-ID: <201427.rc1025290575@nixpkgs.nixlore.dev>
In-Reply-To: <201427.patch.579f230b0a0e@nixpkgs.nixlore.dev>
References: <201427@nixpkgs.nixlore.dev> <201427.patch.579f230b0a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201427#discussion_r1025290575
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -42,8 +42,8 @@ in
>          strings.  The latter is concatenated, interspersed with colon
>          characters.
>        '';
> -      type = with types; attrsOf (either str (listOf str));
> -      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
> +      type = with types; attrsOf (oneOf [ str path (listOf str) ]);
> +      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else "${v}");

This logic should be represented by a type instead, so that we can have

```suggestion
      type = with types; attrsOf (envVarSep ":");
```

That will also make it unnecessary to copy this option's internal in the other file.
