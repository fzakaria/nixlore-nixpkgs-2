From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 19:54:30 +0000
Message-ID: <241973.rc1320852313@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320746404@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320746404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320852313
X-GitHub-Login: Ma27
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

> Done. 

I assume this was meant to be in another thread?

But yeah, seems as if there's not much to check unfortunately :/ 
I _may_ try out implementing a more detailed test, but this checks at least if everything starts up correctly and since there don't seem to be more meaningful healthchecks that are trivial to implement, let's keep it that way for now.

One thing though: can you please add this to `passthru.tests` of the synapse package? That way it gets built whenever the synapse package is touched.
