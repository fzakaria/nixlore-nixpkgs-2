From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.svgcairo: Add darwin-specific cpp flag back, re-organize patch locations
Date: Fri, 22 Oct 2021 04:07:17 +0000
Message-ID: <142492.rc734220634@nixpkgs.nixlore.dev>
In-Reply-To: <142492.patch.9120d6ee6bfd@nixpkgs.nixlore.dev>
References: <142492@nixpkgs.nixlore.dev> <142492.patch.9120d6ee6bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142492#discussion_r734220634
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1273,21 +1273,14 @@ self: super: {
> [...]
> +  # This upstream MR fixes the linux build
> +  # > https://github.com/gtk2hs/svgcairo/pull/10
> +  # but removing `-D__attribute__(A)=` breaks darwin so we incorporate
> +  # the changes there with another fix made necessary by `librsvg` update here:
> +  # > https://github.com/NixOS/nixpkgs/commit/08fcd73d9dc9a28aa901210b259d9bfb3c228018
> +  svgcairo = appendPatch super.svgcairo (pkgs.fetchpatch {
> +    url = "https://github.com/dalpd/svgcairo/commit/92957713bfd6a9aa44bc4f9bc46f38e26ced1a79.patch";
> +    sha256 = "10c5nqaray38xiqlckgfdr7ls657ib3s89b4ik20mszyq92pp9xh";

I'm not sure I follow exactly why all of this is necessary, but can you report this all upstream (or, even better, open a PR fixing this upstream)?  If any of this is Nixpkgs-specific (and doesn't make sense to report upstream), could you make that clear in this comment?

It would be nice to have an upstream issue tracking all the changes that need to be made here, so that we know when we can remove this patch.
