From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Mon, 25 Oct 2021 20:38:15 +0000
Message-ID: <138407.rc735949093@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r735949093
X-GitHub-Login: sternenseemann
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

> If the versioned Haskell packages are meant for internal-use-only, then is there some way we can make that more obvious for end-users?

IMO, this is quite clear already: They get added and removed all the time. If you want something stable, you'll have to use `callHackage` or similar. Given that, they can be used by downstream users with the limitation that they may need continuous updating (which is fine, given updating your nixpkgs pin always involves some churn if you have very specific version bounds).

> Could we just freeze the versioned packages as well?

Not sure how much effort this would be in `hackage2nix`, but I don't think this is worth it either way.

> Is there a good reason to even have the versioned attributes generated automatically?

Mainly iteration time, I think. Regenerating `hackage-packages.nix` is still quite slow unfortunately. Would save 1500-2000 package entries in that file though (at least that's my estimate, would need to be tested ofc).
