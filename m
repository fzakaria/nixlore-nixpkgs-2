From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 27 Apr 2023 18:45:26 +0000
Message-ID: <197547.rc1179557117@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.805478515711@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.805478515711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1179557117
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -691,11 +685,18 @@ rec {
> [...]
>      };
>  
> +    # A submodule (like typed attribute set). See NixOS manual.
> +    submodule = modules: submoduleWith {
> +      shorthandOnlyDefinesConfig = true;
> +      modules = toList modules;
> +    };
> +

This code has been moved around unnecessarily
