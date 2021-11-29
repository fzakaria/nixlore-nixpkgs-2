From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fakedata: Disable test suite
Date: Mon, 29 Nov 2021 11:07:33 +0000
Message-ID: <147768.rc758257553@nixpkgs.nixlore.dev>
In-Reply-To: <147768.rc757974089@nixpkgs.nixlore.dev>
References: <147768@nixpkgs.nixlore.dev> <147768.rc757974089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147768#discussion_r758257553
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -54,6 +54,11 @@ self: super: {
>    ghc-datasize = disableLibraryProfiling super.ghc-datasize;
>    ghc-vis = disableLibraryProfiling super.ghc-vis;
>  
> +  # The test suite for fakedata is failing and packages hedgehog-fakedata and
> +  # fakedata-quickcheck depending on it are transitevely broken so we're
> +  # disabling tests here to make them work.
> +  fakedata = dontCheck super.fakedata;

Yeah so, about that: I was under the impression that the tests were failing on master too but trying it again on my local it seems they're different errors so it looks like I'm doing something wrong. I'm saying that because `fakedata_1_0_1` actually builds fine and looking into the repository again it seems the test suite was fixed here:  https://github.com/fakedata-haskell/fakedata/commit/4182ff14bb0aa8513ac30f5860506b3bb96482a0

I took a look at `update-hackage.sh` and the comment in `regenerate-hackage-packages.sh` and I realize we're updating the hash of the all-cabal-hashes so the packages are up-to-date but I'm not really sure I understand how the underscored versions come and go. Given 1.0.1 will replace the de-facto version at some point this will fix itself but until then it seems to me like an assignment like the following is the way to go:
```
fakedata = self.fakedata_1_0_1;
``` 
so I just updated the commit to do that, let me know if that sounds good to you too.
