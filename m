From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Wed, 21 Apr 2021 02:00:09 +0000
Message-ID: <120010.rc617148822@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc617128893@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc617128893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r617148822
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +    sha256 = "0khacsmpr54d18vmkrkqbbp2idf137gwjv3gsilxp9s76k4cjsv1";
>    };
>  
> -  cargoSha256 = "sha256-F5EjBWHBNaQipxCi9Kiz5UTPMU0DuRf15NIVVvhiRxY=";
> +  cargoSha256 = "1y5xxldjccdxn31b2wzdy71jh5kdxl3jwslf1haf83jicfvzanba";
>  
>    buildInputs =
>      lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

that `[ Security ]` makes the build fail, complaining about the variable `Security` not being defined.
importing it gives me this error:
```
error: anonymous function at /home/crns/code/repos/NixOS/nixpkgs/pkgs/servers/sozu/default.nix:1:1 called without required argument 'Security', at /home/crns/code/repos/NixOS/nixpkgs/lib/customisation.nix:69:16
```
what am I missing?
