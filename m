From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Sun, 23 Oct 2022 16:41:47 +0000
Message-ID: <190181.rc1002737550@nixpkgs.nixlore.dev>
In-Reply-To: <190181.rc998158667@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.rc998158667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r1002737550
X-GitHub-Login: RaitoBezarius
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

Will ad multiple zones :)
