From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digits: unbreak
Date: Tue, 01 Mar 2022 04:04:33 +0000
Message-ID: <162269.rc816433056@nixpkgs.nixlore.dev>
In-Reply-To: <162269.rc816381037@nixpkgs.nixlore.dev>
References: <162269@nixpkgs.nixlore.dev> <162269.rc816381037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162269#discussion_r816433056
X-GitHub-Login: cdepillabout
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

@bbigras What app are you trying to package?  Have you talked to those app maintainers about this dependency?

In general, we try to get Haskell-related stuff fixed upstream, since it benefits the entire Haskell community (instead of just selfishly benefiting only the Nix community).

If you don't want to put in the effort to get this fixed upstream, then we have to decide whether we want to put in the effort to bloat nixpkgs with patch files, carry around these nixpkgs-specific changes, etc.  The decision would be swayed by how popular the app is and how many people would potentially use it.
