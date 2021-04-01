From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: unbreak
Date: Thu, 01 Apr 2021 18:34:43 +0000
Message-ID: <118217.rc605866330@nixpkgs.nixlore.dev>
In-Reply-To: <118217.patch.499b78d1d4d4@nixpkgs.nixlore.dev>
References: <118217@nixpkgs.nixlore.dev> <118217.patch.499b78d1d4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118217#discussion_r605866330
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1715,6 +1715,13 @@ self: super: {
>    # Issue reported upstream, no bug tracker url yet.
>    darcs = doJailbreak super.darcs;
>  
> +  # Too strict version bounds on ansi-terminal;
> +  colourista = doJailbreak (appendPatch super.colourista

With the patch, jailbreak shouldn't be necessary (or rather the patch is kinda pointless).
