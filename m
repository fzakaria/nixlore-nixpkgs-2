From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Wed, 09 Aug 2023 23:01:54 +0000
Message-ID: <247977.rc1289338372@nixpkgs.nixlore.dev>
In-Reply-To: <247977.rc1288233788@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev> <247977.rc1288233788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977#discussion_r1289338372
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

> Point №2 implemented. The offending rec was removed. Commit message was elaborated. This felt kinda busywork-ish, to be honest.

I am trying a middle ground here.
On a hand, @drupol is right about how easy is to forget things on the backlog.
On the other, it is important to document the changes done in a large PR, especially in this case when a cosmetic refactor piggybacks on another one.

> I would agree that one package per commit could a good idea when you actually change the derivations in question, but this does not, and splitting this patchset into 300 separate commits would just spam the log.

Point taken.

I was thinking on the possibilities of a future bisection, and a treewide monolitic PR makes it a bit problematic.

But treewides are not so hard to debug (except the Elisp ones!).
