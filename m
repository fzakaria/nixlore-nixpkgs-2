From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add prettier plugin
Date: Wed, 04 Aug 2021 17:28:44 +0000
Message-ID: <132503.rc682818658@nixpkgs.nixlore.dev>
In-Reply-To: <132503.patch.e7bb6696cb26@nixpkgs.nixlore.dev>
References: <132503@nixpkgs.nixlore.dev> <132503.patch.e7bb6696cb26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132503#discussion_r682818658
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -5,6 +5,8 @@
>  , "@bitwarden/cli"
>  , "@hyperspace/cli"
>  , "@nestjs/cli"
> +, "@prettier/plugin-pug"
> +, "@prettier/plugin-xml"

`nodePackages` only supports packaging of command line tools and not libraries. This means that Prettier extensions currently can't be packaged in Nixpkgs as a standalone package. Even if you install `prettier` and `@prettier/plugin-pug` from `nodePackages` into the same environment, `prettier` won't be able to find `@prettier/plugin-pug` because they do not share a common `node_modules` directory.

If you want to use Prettier extensions, I believe you should install them using npm/node2nix/yarn2nix on a per-project basis.
