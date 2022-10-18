From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Tue, 18 Oct 2022 15:29:51 +0000
Message-ID: <190181.rc998397748@nixpkgs.nixlore.dev>
In-Reply-To: <190181.rc998158667@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.rc998158667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r998397748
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

Yeah, they should ; I guess I am so in the organization of NixCon that each time I find a bit of time to do some nixpkgs that I really enjoy I have to make it about NixCon and find it funny to put it there :D
