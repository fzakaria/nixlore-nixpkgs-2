From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.22.0 -> 0.23.0
Date: Thu, 12 Oct 2023 21:41:00 +0000
Message-ID: <259745.rc1357453074@nixpkgs.nixlore.dev>
In-Reply-To: <259745.patch.70c8adce8d3b@nixpkgs.nixlore.dev>
References: <259745@nixpkgs.nixlore.dev> <259745.patch.70c8adce8d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259745#discussion_r1357453074
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
> @@ -33,9 +33,9 @@ buildGoModule rec {
>  
>    postPatch = ''
>      substituteInPlace 'misc/systemd/ipfs.service' \
> -      --replace '/usr/bin/ipfs' "$out/bin/ipfs"
> +      --replace '/usr/local/bin/ipfs' "$out/bin/ipfs"
>      substituteInPlace 'misc/systemd/ipfs-hardened.service' \
> -      --replace '/usr/bin/ipfs' "$out/bin/ipfs"

tested via 

```
[nix-shell:~/.cache/nixpkgs-review/pr-259745-1]$ which ipfs
/nix/store/m1cn25jpc5mcf8p7n72rfw2r2arb36rw-kubo-0.23.0/bin/ipfs
```

and 

```
[nix-shell:~/.cache/nixpkgs-review/pr-259745-1]$ ipfs --version
ipfs version 0.23.0
```
