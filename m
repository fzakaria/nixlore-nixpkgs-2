From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 23:50:23 +0000
Message-ID: <221109.rc1139462220@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138180911@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138180911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139462220
X-GitHub-Login: roberth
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

It's not great, and I'm afraid I'm the one who's responsible for this name, as I've cleaned up specialisations.
Let's keep the name as is, certainly for now, and not introduce new names if we don't have to. The PR is scary enough as it is.

What we can do though, is document the status quo.
