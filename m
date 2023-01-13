From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 20:20:38 +0000
Message-ID: <208414.rc1069987455@nixpkgs.nixlore.dev>
In-Reply-To: <208414.patch.9fdd97298b6b@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.patch.9fdd97298b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069987455
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -38,11 +39,7 @@ in {
> [...]
>        };
>  
> -      binfmt = mkOption {
> -        type = types.bool;
> -        default = false;
> -        description = lib.mdDoc "Register Java program execution with binfmt";
> -      };
> +      binfmt = mkEnableOption (lib.mdDoc "Register Java program execution with binfmt");

This will make an option with the description "Whether to enable Register Java program execution with binfmt", which is a bit awkward

What about something like "Java program execution with binfmt" or "binfmt registration for Java program execution"? (so that way it would come out to "Whether to enable Java program execution with binfmt" or "Whether to enable binfmt registration for Java program execution")

Alternatively it can go back to the original option you had here (as I mentioned it's more of a preference thing, and I was mostly just letting you know it existed for constructs like that)
