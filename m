From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 09:28:28 +0000
Message-ID: <93365.rc457217880@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456847436@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456847436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r457217880
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/helptags.patch b/pkgs/applications/editors/spacevim/helptags.patch
> @@ -0,0 +1,18 @@
> [...]
> +index 16688680..fcafd6f7 100644
> +--- a/autoload/SpaceVim.vim
> ++++ b/autoload/SpaceVim.vim
> +@@ -1255,13 +1255,6 @@ function! SpaceVim#end() abort
> +     let &helplang = 'jp'
> +   endif
> +   ""
> +-  " generate tags for SpaceVim

> are stored in /nix/store which is a read-only directory structure that is CAS (content addressable storage).

While the reasoning about your patch is correct, I'd like to point out that `/nix/store` is actually not entirely content-addressable: this is true for [`fixed-output derivations`](https://nixos.org/nixos/nix-pills/nix-store-paths.html#idm140737319611824), but not for package-definitions since the hash is generated using the derivation's source.

Efforts towards more content-addressability (i.e. hashing a derivation's output) are proposed here: https://github.com/NixOS/rfcs/pull/62
