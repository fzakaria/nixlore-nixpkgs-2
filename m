From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Thu, 27 Jul 2023 07:36:52 +0000
Message-ID: <245250.rc1275855736@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1274810036@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1274810036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1275855736
X-GitHub-Login: arianvp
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

Cool! Clear! I might make a follow-up PR to expose this as an option then (and try to come up with something different than `postBootCommands`).
