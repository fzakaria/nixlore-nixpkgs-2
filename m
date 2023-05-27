From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.basement`: fix build on `i686-linux`
Date: Sat, 27 May 2023 13:54:25 +0000
Message-ID: <234433.rc1207990489@nixpkgs.nixlore.dev>
In-Reply-To: <234433.patch.83f6c2617c66@nixpkgs.nixlore.dev>
References: <234433@nixpkgs.nixlore.dev> <234433.patch.83f6c2617c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234433#discussion_r1207990489
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -209,6 +209,8 @@ self: super: {
>    ### END HASKELL-LANGUAGE-SERVER SECTION ###
>    ###########################################
>  
> +  basement = appendPatch ./patches/basement-fix-32-bit.patch super.basement;

A couple things:

- We generally try not to carry around patches in Nixpkgs.  Is there any way you could pull this patch from upstream using `fetchpatch`?  There should be a bunch of examples in this file.
- I'm a little bit concerned about taking patches for one of these foundational packages that upstream hasn't approved.  Could you make it so this patch is only applied on the architectures it is needed, instead of every architecture?
- Could you add a comment in the code explaining what this patch is for, when it can be removed, where it came from, etc?
