From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Fri, 21 Apr 2023 16:43:54 +0000
Message-ID: <207758.rc1173977512@nixpkgs.nixlore.dev>
In-Reply-To: <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev> <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#discussion_r1173977512
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -124,25 +229,58 @@ in
> [...]
>            name =  "nftables-rules";
>            executable = true;
>            text = ''
>              #! ${pkgs.nftables}/bin/nft -f
> -            flush ruleset
> -            ${if cfg.rulesetFile != null then ''
> +            # previous deletions, if any
> +            include "${deletionsScriptVar}"

after applying this patch with a nixos-rebuild switch, nfttables.service failed with following error:

```
Apr 22 00:36:33 xx systemd[1]: Reloading nftables firewall...
Apr 22 00:36:33 xx gfzcn50sarqv9s711n1zfy6yky1wa2rf-nftables-rules[1274297]: /nix/store/gfzcn50sarqv9s711n1zfy6yky1wa2rf-nftables-rules:3:1-42: Error: File not found: /var/lib/nftables/deletions.nft
Apr 22 00:36:33 xx gfzcn50sarqv9s711n1zfy6yky1wa2rf-nftables-rules[1274297]: include "/var/lib/nftables/deletions.nft"
Apr 22 00:36:33 xx gfzcn50sarqv9s711n1zfy6yky1wa2rf-nftables-rules[1274297]: ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

I have to manually restart nftables.service again to work. Maybe we missed a check for deletionsScriptVar here?
