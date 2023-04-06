From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 22:12:36 +0000
Message-ID: <189099.rc1160297972@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160297972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,56 +1,55 @@
> [...]
> -        type = types.attrsOf types.path;
> -        default = {};
> -        description = lib.mdDoc "Set of dconf profile files, installed at {file}`/etc/dconf/profiles/«name»`.";
> -        internal = true;
> +            databases = lib.mkOption {
> +              type = with lib.types; listOf (oneOf [ attrs str path package ]);
> +              default = [];
> +              description = lib.mdDoc "List of data sources for the profile. An element can be an attrset, or the path of an already compiled database.";

Missing explanation of string argument.
