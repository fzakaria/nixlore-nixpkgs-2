From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-slack: Slim down dependencies
Date: Thu, 30 Dec 2021 09:27:19 +0000
Message-ID: <152610.rc776639567@nixpkgs.nixlore.dev>
In-Reply-To: <152610.patch.2b91dfd19b83@nixpkgs.nixlore.dev>
References: <152610@nixpkgs.nixlore.dev> <152610.patch.2b91dfd19b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152610#discussion_r776639567
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
> @@ -8,22 +8,39 @@ let
> [...]
> +    nodejs = nodejs-slim;
>    };
> +  pname = "matrix-appservice-slack";
>  in
>  nodePackages.package.override {
> -  pname = "matrix-appservice-slack";
>  
>    inherit src;

Shouldn't this also include `pname` now that you moved it to the `let` above?
