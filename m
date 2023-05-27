From: "ivanbakel" <ivanbakel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.basement`: fix build on `i686-linux`
Date: Sat, 27 May 2023 14:01:16 +0000
Message-ID: <234433.rc1207995718@nixpkgs.nixlore.dev>
In-Reply-To: <234433.rc1207990489@nixpkgs.nixlore.dev>
References: <234433@nixpkgs.nixlore.dev> <234433.rc1207990489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234433#discussion_r1207995718
X-GitHub-Login: ivanbakel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -209,6 +209,8 @@ self: super: {
>    ### END HASKELL-LANGUAGE-SERVER SECTION ###
>    ###########################################
>  
> +  basement = appendPatch ./patches/basement-fix-32-bit.patch super.basement;

>We generally try not to carry around patches in Nixpkgs. Is there any way you could pull this patch from upstream using fetchpatch? There should be a bunch of examples in this file.

Yes, but it's tricky to do because technically the upstream patch is itself broken (it doesn't cover enough GHC versions.) We could do some string replacement here, but it's non-obvious - it would involve replacing one compiler version with another, only on added lines in the patch.

>Could you make it so this patch is only applied on the architectures it is needed, instead of every architecture?

This is done now (in fact the patch broke other architectures.)

>Could you add a comment in the code explaining what this patch is for, when it can be removed, where it came from, etc?

Will do.
