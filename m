From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Fri, 04 Mar 2022 22:55:20 +0000
Message-ID: <158605.rc819970685@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501934@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819970685
X-GitHub-Login: mweinelt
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

Actually we have multiple places now where that happens and I think its better to keep them.

https://github.com/mweinelt/nixpkgs/blob/cb07d9b0f866762370c93b886509042ef177503f/nixos/modules/services/matrix/matrix-synapse.nix#L496-L501
