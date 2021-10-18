From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 19:18:08 +0000
Message-ID: <140792.rc731241208@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730233088@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730233088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r731241208
X-GitHub-Login: roberth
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

I don't know of a better name. I agree it isn't great, but inventing a new term doesn't seem great either. Let's just leave it at `sources`.
