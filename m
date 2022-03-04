From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Fri, 04 Mar 2022 23:45:09 +0000
Message-ID: <158605.rc819986611@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501934@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819986611
X-GitHub-Login: piegamesde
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

@pennae Has this already been done before in nixpkgs? Also, if you suggest splitting out the module into a second file, that would be really ugly. Are there options to do what you said but keep it in one file?

The first naive approach would be to have both modules in a `let` binding on a single file and then merge them at the bottom. The second idea that comes to my head are submodules—can they have their own `meta` attribute that only applies to the options within them?

As a third option, and this one requires changes to the system: how about having the option to disable the sandbox selectively for a list of options in the `meta` section?
