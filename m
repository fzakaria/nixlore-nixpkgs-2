From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] antlr4: 4.8.x -> 4.11.x
Date: Tue, 27 Dec 2022 11:40:26 +0000
Message-ID: <207851.rc1057629050@nixpkgs.nixlore.dev>
In-Reply-To: <207851.patch.9de9273f33ad@nixpkgs.nixlore.dev>
References: <207851@nixpkgs.nixlore.dev> <207851.patch.9de9273f33ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207851#discussion_r1057629050
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
> @@ -2,11 +2,20 @@
> [...]
> +    packageOverrides = self: super: {
> +      antlr4-python3-runtime = super.antlr4-python3-runtime.override {
> +        antlr4 = antlr4_9;
> +      };
> +    };
> +  };
> +
> +  baserow_premium = with python.pkgs; ( buildPythonApplication rec {

Why not add this to the overrides and use `buildPythonPackage`?
