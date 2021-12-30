From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-slack: Slim down dependencies
Date: Thu, 30 Dec 2021 09:43:25 +0000
Message-ID: <152610.rc776647215@nixpkgs.nixlore.dev>
In-Reply-To: <152610.rc776639567@nixpkgs.nixlore.dev>
References: <152610@nixpkgs.nixlore.dev> <152610.rc776639567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152610#discussion_r776647215
X-GitHub-Login: kampka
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

The name part is already handled by `node2nix` so assigning the `pname` only really makes sense if you want to rename the package. In this case, it is more or less a no-op, so I moved it to the `let` block to have a nicer test name.
