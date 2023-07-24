From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.7 -> 1.9.8 and redo package
Date: Mon, 24 Jul 2023 18:06:08 +0000
Message-ID: <245170.rc1272590131@nixpkgs.nixlore.dev>
In-Reply-To: <245170.patch.d6cb7c46b2f9@nixpkgs.nixlore.dev>
References: <245170@nixpkgs.nixlore.dev> <245170.patch.d6cb7c46b2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245170#discussion_r1272590131
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-4TPc9J9u0rO9WfZVbFWwVAM5WY3n5zJdhIlNYiZNRoM=";
> +  };
>  
> -  packageJSON = ./package.json;
> -  yarnFlags = [ "--production" ];
> +in stdenv.mkDerivation rec {

How about using a better overriding practice like the `finalAttrs` pattern?

```suggestion
in stdenv.mkDerivation (finalAttrs: {
```
