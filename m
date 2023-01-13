From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 19:24:23 +0000
Message-ID: <208414.rc1069922841@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1069867764@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1069867764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069922841
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -40,12 +38,38 @@ in
> [...]
>        };
>  
> +      binfmt = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Register Java program execution with binfmt";
> +      };
> +

Yeah it's not really a concern, just a quick note. `mkEnableOption` automatically makes a description of "Whether to enable {whatever you put in the function argument}", so keep that in mind when using it
