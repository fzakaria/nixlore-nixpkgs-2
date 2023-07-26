From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Wed, 26 Jul 2023 21:57:33 +0000
Message-ID: <245250.rc1275520717@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1274810036@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1274810036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1275520717
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
> @@ -0,0 +1,113 @@
> [...]
> +
> +    If strip_nix_store_prefix is True, `/nix/store` is stripped from the target path.
> +    """
> +    if not closure:
> +        return
> +
> +    copy_files_lines: list[str] = []
> +    with open(closure, "r") as f:

Your suggested solution has the downside that it puts the registration into the nix store. We don't actually have to touch the python script to achieve get the registration into our image though.

You can just do `contents."/registration".source = "${closure}/registration"`. Because the closure is a derivation, this would just use the cached derivation and not actually compute anything new. 

Now you can also pick where the registration ends up in your image. E.g. it could be on the root partition while the nix store (potentially dm-verity backed) is on a completely different partition.

On a side note: I'd really want to avoid to proliferate `boot.postBootCommands` in Nixpkgs because I'd love to see scripted activation be replaced by parallel services that perform the activation. Of course you could achieve the same if you just write a service yourself.
