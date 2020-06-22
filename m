From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] hackagePackages.hnix: Disable completion to fix build
Date: Mon, 22 Jun 2020 01:18:19 +0000
Message-ID: <91251.rc443278381@nixpkgs.nixlore.dev>
In-Reply-To: <91251.patch.bc8b615344c6@nixpkgs.nixlore.dev>
References: <91251@nixpkgs.nixlore.dev> <91251.patch.bc8b615344c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91251#discussion_r443278381
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -220,9 +220,7 @@ self: super: {
>    digit = doJailbreak super.digit;
>  
>    # 2020-06-05: HACK: does not passes own build suite - `dontCheck`
> -  hnix = generateOptparseApplicativeCompletion "hnix" (
> -    dontCheck super.hnix
> -    );

Do you know why `generateOptparseApplicativeCompletion` doesn't work for `hnix`?  Is this a problem with `generateOptparseApplicativeCompletion`, or something that needs to be fixed upstream in `hnix`?

If it is the former, can you file an issue about `generateOptparseApplicativeCompletion`?  If it is the later, can you file an issue with `hnix`?

Other than that, this looks good to me.
