From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Fri, 02 Dec 2022 13:31:11 +0000
Message-ID: <172237.rc1038145995@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.5af481f67f29@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.5af481f67f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1038145995
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -0,0 +1,111 @@
> [...]
> +            .v1.init = $init
> +            ' \
> +            --sort-keys \
> +            --arg toplevel "$out" \
> +            --arg init "$out/init" \
> +            < ${json} \
> +            | ${pkgs.jq}/bin/jq \
> +              --sort-keys \ # Slurp all specialisations and inject them as values in .specialisations.{name} = {specialisation bootspec}.

The comment causes the following build error:

```
jq: error: Could not open file Slurp: No such file or directory
jq: error: Could not open file all: No such file or directory
jq: error: Could not open file specialisations: No such file or directory
jq: error: Could not open file and: No such file or directory
jq: error: Could not open file inject: No such file or directory
jq: error: Could not open file them: No such file or directory
jq: error: Could not open file as: No such file or directory
jq: error: Could not open file values: No such file or directory
jq: error: Could not open file in: No such file or directory
jq: error: Could not open file .specialisations.{name}: No such file or directory
jq: error: Could not open file =: No such file or directory
jq: error: Could not open file {specialisation: No such file or directory
jq: error: Could not open file bootspec}.: No such file or directory
```
