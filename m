From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 14:08:30 +0000
Message-ID: <140792.rc730961732@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730233088@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730233088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730961732
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,47 @@ rec {
> [...]
> +   *
> +   * Note that this only works as intended on Nix >= 2.3.
> +   */
> +  writeStringReferencesToFile = string:
> +    let
> +      context = builtins.getContext string;
> +      derivations = lib.attrNames (lib.filterAttrs (n: v: v ? outputs) context);
> +      filePaths = lib.attrNames (lib.filterAttrs (n: v: v ? path) context);

To answer my own question, yes the `builtins.fetch*`ed paths count. I'll change the name to `sources` and add a comment.
