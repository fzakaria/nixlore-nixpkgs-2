From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Wed, 24 Feb 2021 15:32:53 +0000
Message-ID: <113940.rc582059871@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r582059871
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee.nix b/nixos/modules/services/networking/bee/bee.nix
> @@ -0,0 +1,272 @@
> [...]
> +
> +  makeSystemdServiceEntry = id:
> +    let
> +      dataDir        = deriveDataDir id;
> +      namePostfix    = if id == null then "" else "-${toString id}";
> +      serviceName    = "bee${namePostfix}";
> +      configFile     = format.generate "bee.yaml" settings;
> +      settings       = cfg.settings // {

@SuperSandro2000 i could use some help/insight here: i'm generating a version of the configFile for each bee instance. but i also need those configFiles in the `bee-get-addr` script, but i don't know how to get it there.

maybe i should generate a copy of the `bee-get-addr` script for each instance? but i don't see how to merge their generation into this function, and/or how to get the configFile paths to where they would be generated.

any hints/ideas?
