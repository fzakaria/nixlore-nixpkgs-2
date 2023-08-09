From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Wed, 09 Aug 2023 20:41:36 +0000
Message-ID: <247977.rc1289173223@nixpkgs.nixlore.dev>
In-Reply-To: <247977.rc1288233788@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev> <247977.rc1288233788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977#discussion_r1289173223
X-GitHub-Login: oxij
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

@AndersonTorres

> * each package goes to its own commit;
> 
> * if I'm doing something beyond the purpose of the PR, I explain this (especifically the "why"s and "how"s) in the body of the commit.

Point №2 implemented. The offending `rec` was removed. Commit message was elaborated. This felt kinda busywork-ish, to be honest.

As to point №1, I this AFAIK is just not how treewide changes are usually done. Just do `git log -p --grep=treewide` to confirm.

I would agree that one package per commit could a good idea when you actually change the derivations in question, but this does not, and splitting this patchset into 300 separate commits would just spam the log.
