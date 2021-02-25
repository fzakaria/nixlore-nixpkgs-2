From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Thu, 25 Feb 2021 21:23:01 +0000
Message-ID: <113940.rc583209896@nixpkgs.nixlore.dev>
In-Reply-To: <113940.rc582059871@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.rc582059871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r583209896
X-GitHub-Login: SuperSandro2000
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

You could either generate the script from here or call it with the right arguments.
