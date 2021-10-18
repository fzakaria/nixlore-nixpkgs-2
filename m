From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 13:43:15 +0000
Message-ID: <140792.rc730935852@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729948145@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729948145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730935852
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,47 @@ rec {
> [...]
> +  /*
> +   * Extract a string's references to derivations and paths (its
> +   * context) and write them to a text file, removing the input string
> +   * itself from the dependency graph. This is useful when you want to
> +   * make a derivation depend on the string's references, but not its
> +   * contents (to avoid unnecessary rebuilds, for example).
> +   *
> +   * The basic operation this performs is to copy the string context

Ah, I see. Yep, done.
