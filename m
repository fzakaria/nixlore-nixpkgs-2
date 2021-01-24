From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dysnomia: add types
Date: Sun, 24 Jan 2021 13:16:07 +0000
Message-ID: <110679.rc563291115@nixpkgs.nixlore.dev>
In-Reply-To: <110679.rc563289383@nixpkgs.nixlore.dev>
References: <110679@nixpkgs.nixlore.dev> <110679.rc563289383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110679#discussion_r563291115
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
> @@ -103,30 +103,36 @@ in
> [...]
>          description = "An attribute set in which each attribute represents a machine property. Optionally, these values can be shell substitutions.";
> +        type = types.attrsOf types.str;
>          default = {};
>        };
>  
>        containers = mkOption {
>          description = "An attribute set in which each key represents a container and each value an attribute set providing its configuration properties";
> +        type = types.attrsOf types.attrs;

I could go with:
types.attrsOf (types.attrsOf (types.either types.str types.int types.bool) 
what do you think?
