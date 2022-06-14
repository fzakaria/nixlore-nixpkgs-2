From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Tue, 14 Jun 2022 17:30:16 +0000
Message-ID: <163617.rc897107275@nixpkgs.nixlore.dev>
In-Reply-To: <163617.patch.3c4a49f50657@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.patch.3c4a49f50657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r897107275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -464,7 +464,9 @@ rec {
>          disabledModules = m.disabledModules or [];
>          imports = m.require or [] ++ m.imports or [];
>          options = {};
> -        config = addFreeformType (addMeta (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "freeformType"]));
> +        config =
> +          lib.throwIfNot (isAttrs m) "module ${file} (${key}) does not look like a module."

I think this check should be done earlier, ideally at the start of this function, since `m` is always required to be an attribute set, not just for this specific case here.
