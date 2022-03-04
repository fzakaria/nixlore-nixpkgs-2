From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Fri, 04 Mar 2022 23:35:06 +0000
Message-ID: <158605.rc819983806@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501934@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819983806
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +      };
> +    };
> +
> +    environment.systemPackages = [ registerNewMatrixUser ];
> +  };
> +
> +  meta = {
> +    buildDocsInSandbox = false;

when we were working on the doc split we found quite a few modules that use the version of some package to generate links in their docs. the "best" way we've found of getting those links without having the *entire* module docs built outside the sandbox was to import a module with just the dependent options and `buildDocsInSandbox = false`, but keep most of the options in a sandbox-built module. we haven't done that because it's a rather ugly change, but a full module rewrite is in a good position to do that kind of thing. (especially since synapse is growing to a size where it makes sense)
