From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 24 Oct 2022 21:56:58 +0000
Message-ID: <197613.rc1003807481@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1003807481
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/site/yarn.lock";
> +    sha256 = "sha256-uDNPRQTpsgxyC5ks+2Qq/wiKjkbjWwSO+cJc5X6qmAA=";
> +  };
> +
> +  yarn16 = pkgs.yarn.override { nodejs = pkgs.nodejs-16_x; };
> +  nodePackages16 = pkgs.nodePackages.override { nodejs = pkgs.nodejs-16_x; };
> +in

I don't think that it's necessary to have these in the `let` block.
