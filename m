From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digits: unbreak
Date: Tue, 01 Mar 2022 01:31:15 +0000
Message-ID: <162269.rc816381037@nixpkgs.nixlore.dev>
In-Reply-To: <162269.patch.d9ef2dfa0274@nixpkgs.nixlore.dev>
References: <162269@nixpkgs.nixlore.dev> <162269.patch.d9ef2dfa0274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162269#discussion_r816381037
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

In general we try to not carry around patches in Nixpkgs if at all possible.

Is there some upstream you can send this patch to, and then pull it in here with `fetchpatch`?  There should be a bunch of examples of `fetchpatch` in this file.  Also make sure to post a link so that other maintainers can see if it ever gets merged in.

If there is no upstream, then maybe you could take over maintenance on Hackage?
