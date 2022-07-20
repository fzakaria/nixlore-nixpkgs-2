From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makePkgconfigItem: init new function to generate pc files
Date: Wed, 20 Jul 2022 03:01:03 +0000
Message-ID: <178567.rc925118946@nixpkgs.nixlore.dev>
In-Reply-To: <178567.patch.7249b8a2f331@nixpkgs.nixlore.dev>
References: <178567@nixpkgs.nixlore.dev> <178567.patch.7249b8a2f331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178567#discussion_r925118946
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-pkgconfigitem/default.nix b/pkgs/build-support/make-pkgconfigitem/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +
> +let
> +  # only 'out' has to be changed, otherwise it would be replaced by the out of the writeTextFile
> +  placeholderToSubstVar = builtins.replaceStrings [ "${placeholder "out"}" ] [ "@out@" ];
> +
> +  replacePlaceholderAndListToString = x:
> +    if builtins.isList x then placeholderToSubstVar (builtins.concatStringsSep " " x) else placeholderToSubstVar x;

```suggestion
    if builtins.isList x 
    then placeholderToSubstVar (builtins.concatStringsSep " " x) 
    else placeholderToSubstVar x;
```
