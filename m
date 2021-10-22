From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.svgcairo: Add darwin-specific cpp flag back, re-organize patch locations
Date: Fri, 22 Oct 2021 05:53:34 +0000
Message-ID: <142492.rc734252784@nixpkgs.nixlore.dev>
In-Reply-To: <142492.rc734220634@nixpkgs.nixlore.dev>
References: <142492@nixpkgs.nixlore.dev> <142492.rc734220634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142492#discussion_r734252784
X-GitHub-Login: dalpd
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

Ah yeah, sure; I don't think any of these are nix-specific but I didn't open a PR upstream as the PR this builds on has been sitting there untouched for a while. I can open a PR to fix the build flags with darwin support and to bump `librsvg` then update here.

Actually I'm not sure if I want to add the `librsvg` bump to the upstream MR as it's pulling the lower bound to quite a recent version, I think I'll keep it separate.
