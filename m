From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 13:53:11 +0000
Message-ID: <140792.rc730945450@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730233088@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730233088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730945450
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

Okay, but `sources` sounds a bit confusing in this context, as does `sourcePaths`, imo. Do you have a suggestion for a better name? Also, just out of curiosity, what else counts as a source? `builtins.fetch*`ed paths?
