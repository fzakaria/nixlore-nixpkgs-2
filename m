From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 16:04:15 +0000
Message-ID: <140792.rc729948145@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729948145
X-GitHub-Login: roberth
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

This whole comment is picked up by the Nixpkgs manual. This paragraph explains the implementation, which I don't think is necessary for the manual. Could you move this part into the function body?
