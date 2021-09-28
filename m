From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 28 Sep 2021 13:42:59 +0000
Message-ID: <138407.rc717591183@nixpkgs.nixlore.dev>
In-Reply-To: <138407.patch.d8b3d608858d@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.patch.d8b3d608858d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r717591183
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1593,7 +1585,7 @@ self: super: {
>  
>    # 2020-12-05: http-client is fixed on too old version
>    essence-of-live-coding-warp = doJailbreak (super.essence-of-live-coding-warp.override {
> -    http-client = self.http-client_0_7_8;
> +    http-client = self.http-client_0_7_9;

I'm not sure I understand what is going on here.  Why is `http-client` going from version `0.7.8` to `0.7.9`?

I was under the impression that we generally don't want to update versions of things on the release branches, unless there was some reason to explicitly do it.

In this same file, above we have `haskeline_0_8_1_2` becoming `haskeline_0_8_2`, but I guess this means that`haskeline_0_8_1_2` is no longer available?  If so, I imagine this approach won't work as-is, since we definitely don't want to remove derivations that people may be using.  Something like this is of course okay to do on `master` / unstable, but not for the release branches.
