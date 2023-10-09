From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Mon, 09 Oct 2023 10:31:16 +0000
Message-ID: <236729.rc1350128006@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1350128006
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -301,42 +227,103 @@ in
> [...]
> +                  # For a local target, unallow both the dataset and its parent,
> +                  # because at this stage we have no way of knowing if the allow command
> +                  # did execute on the parent dataset or not in the ExecStartPre=.
> +                  # We can't run the same if-then-else in the post hook
> +                  # since the dataset should have been created at this point.
> +                  concatMap
> +                    (dataset: [ (zfsUnallow dataset) (zfsUnallow (builtins.dirOf dataset)) ])
> +                    (localDatasetName c.target) ++

This logic (delegating to the parent for local targets) also seems good to me.
(It could use the same implementation for `ExecStopPost` as in line 282.)
