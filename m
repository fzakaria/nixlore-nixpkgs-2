From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Tue, 12 Jan 2021 11:56:49 +0000
Message-ID: <108947.rc555717170@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc555281971@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc555281971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555717170
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -29,6 +45,14 @@ in
>          type = types.bool;
>        };
>  
> +      translateEnvironment = mkOption {

Maybe an attrset is a nice solution?
```
{ "foreign-env" = fenv-case; "babelfish" = babelfish-case; }.${cfg.translator}
```
