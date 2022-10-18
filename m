From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Tue, 18 Oct 2022 12:43:55 +0000
Message-ID: <190181.rc998158667@nixpkgs.nixlore.dev>
In-Reply-To: <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r998158667
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage.nix b/nixos/tests/garage.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +      for key in nodes:
> +        for other_key in nodes:
> +          if other_key != key:
> +            other_id = node_ids[other_key]
> +            get_machine(key).succeed(f"garage-manage node connect {other_id.node_id}@{other_id.host}")
> +
> +      # Provide a unique zone called `nixcon` for all the nodes.

Shouldn't zones be numbered (dc1) or location-based, so one can conclude, that these are used for redundancy decisions?

And maybe add a warning, that this test use only one zone.
I heard rumors, that such tests are used to bootstrap these services. ;)

BTW: Why is this zone called nixcon? ;)
