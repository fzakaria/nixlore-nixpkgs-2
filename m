From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digits: unbreak
Date: Tue, 01 Mar 2022 16:43:26 +0000
Message-ID: <162269.rc816950260@nixpkgs.nixlore.dev>
In-Reply-To: <162269.rc816381037@nixpkgs.nixlore.dev>
References: <162269@nixpkgs.nixlore.dev> <162269.rc816381037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162269#discussion_r816950260
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2318,4 +2318,9 @@ self: super: {
>    # Too strict bounds on chell: https://github.com/fpco/haskell-filesystem/issues/24
>    system-fileio = doJailbreak super.system-fileio;
>  
> +  # 2022-02-28: Unmaintained. Distribution.Simple must have changed since 2016
> +  digits = appendPatches [
> +    ./patches/digits-fix-162266.patch
> +  ] super.digits;

Upstream seems to be a pain to package indeed, as it uses Stackage LTS 16 and even pins some packages to git revisions. Getting upstream to update / pull out problematic dependencies would help a lot, I'd guess.
