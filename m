From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 14:12:39 +0000
Message-ID: <241973.rc1320778005@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320746404@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320746404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320778005
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse-workers.nix b/nixos/tests/matrix/synapse-workers.nix
> @@ -0,0 +1,53 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    homeserver.wait_for_unit("matrix-synapse.service");
> +    homeserver.wait_for_unit("matrix-synapse-worker-federation_sender.service");

Looking through the upstream documentation I'm pretty sure we can't use the health check endpoint for this as it always returns 200 OK (yes, even if the redis connection fails) and I don't see any useful metrics that could be used for this either.
