From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix ordering of subsections and refactor
Date: Mon, 24 Oct 2022 01:16:21 +0000
Message-ID: <196617.rc1002812132@nixpkgs.nixlore.dev>
In-Reply-To: <196617.rc999610258@nixpkgs.nixlore.dev>
References: <196617@nixpkgs.nixlore.dev> <196617.rc999610258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196617#discussion_r1002812132
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -1,72 +1,71 @@
> [...]
> -  sshEnabled = cfg.sshAccess != [ ];
> -  serviceEnabled = cfg.instances != { };
> -  attr2Lines = attr:
> +  # The priority of an option or section.
> +  # The configurations format are order-sensitive. Pairs are added as children of
> +  # the last sections if possible, otherwise, they start a new section.
> +  # We sort them in topological order to put orphan pairs first,
> +  # follows by sections may contain it.

Rephrased.
