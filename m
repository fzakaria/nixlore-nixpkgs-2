From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:28:11 +0000
Message-ID: <221109.rc1138180911@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138180911
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-system.nix b/nixos/lib/eval-config-system.nix
> @@ -0,0 +1,56 @@
> [...]
> +    modulesLocation = (builtins.unsafeGetAttrPos "modules" args).file or null;
> +    locatedModules = if modulesLocation == null then modules
> +      else map (lib.setDefaultModuleLocation modulesLocation) modules;
> +
> +    # `noUserModules` is a contract consumed by
> +    # modules/system/activation/specialisation.nix
> +    # TODO (during review): critically revise & discuss! (and then remove this line :-)
> +    noUserModules = standardModules;

Is that the right name for the contract at the site of consuption?

```nix
{
          extend =
            if local.config.inheritParentConfig
            then extendModules
            else noUserModules.extendModules;
}
``` 

Imho, "no user modules" is a bit ambigous as it refers to "everything else" and that only makes sense for someone who knows what "everything" is.

`standardModules` might not be perfect, but a positive rather than a negative naming might help understanding.

Overarching though is the question if we can change that contract (here or in a follow up PR), at all?
