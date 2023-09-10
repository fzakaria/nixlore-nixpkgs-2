From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 10:57:32 +0000
Message-ID: <241973.rc1320746404@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.ca1ffe586948@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.ca1ffe586948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320746404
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

I know that it's probably very hard to actually VM-test a worker-setup. However I'm pretty sure that this smoketest will probably miss a lot of things that don't result in the service crashing (e.g. failure to connect to Redis is such a case). So I'd suggest one of the following things:

* expose a metrics listener on the worker and check $metric indicating that things seem fine.
* create a receiver and check if you can connect to the port exposed.
