From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Wed, 09 Aug 2023 16:49:42 +0000
Message-ID: <247977.rc1288893243@nixpkgs.nixlore.dev>
In-Reply-To: <247977.rc1288233788@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev> <247977.rc1288233788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977#discussion_r1288893243
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
> @@ -16,38 +16,45 @@
> [...]
> +in
> +
>  rustPlatform.buildRustPackage rec {
>    pname = "proxmox-backup-client";
> -  version = "3.0.1";
> +  inherit version;
>  
> -  srcs = [

About the `rec` thing:

- only `stdenv.mkDerivation` supports this today
- `let` is elegant but unnatural, because it throws the attributes too far from they are referenced.

For now I will allow this usage of "let against rec".

Nonetheless, **remember removing the `rec`**!
