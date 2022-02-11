From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2021-08-11 -> 2021-12-17
Date: Fri, 11 Feb 2022 02:59:47 +0000
Message-ID: <152427.rc804328991@nixpkgs.nixlore.dev>
In-Reply-To: <152427.patch.5898812d2ff0@nixpkgs.nixlore.dev>
References: <152427@nixpkgs.nixlore.dev> <152427.patch.5898812d2ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152427#discussion_r804328991
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
> @@ -36,107 +77,162 @@ let
> [...]
> +    '';
> +
> +    enableParallelBuilding = true;
> +
> +    postPatch = ''
> +      # Remove some (seemingly?) broken tests.
> +      rm \
> +        t/queue-runner/notifications.t

I think this is solved by https://github.com/NixOS/hydra/pull/1140 given this output:

```
[  FAIL  ]  job 54  +~Pre-build the job, upload to the cache, and then delete locally
[  FAIL  ]  job 54    + Reading the output's log succeeds
[  DEBUG ]  job 54    | queue-runner/notifications.t line 46
(  DIAG  )  job 54    | +-----+----+-------+
(  DIAG  )  job 54    | | GOT | OP | CHECK |
(  DIAG  )  job 54    | +-----+----+-------+
(  DIAG  )  job 54    | | 256 | eq | 0     |
(  DIAG  )  job 54    | +-----+----+-------+

```

I'm a bit shy to merge that PR, but I'll give it a shot early next week.
