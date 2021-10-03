From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sun, 03 Oct 2021 09:26:17 +0000
Message-ID: <138407.rc720798756@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r720798756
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

> Possibly put some sort of builtins.trace log message on all the versioned packages that aren't in extra-packages saying they are not meant to be used.

This wouldn't work since it'd break our use of versioned attributes.

> Although, I don't know how I feel about going forward with considering the versioned packages as internal. Sometimes they are convenient to have.

We don't need to forbid their use, they just change. It's a personal trade-off to make: Do I want to fix this (possibly) every few weeks and try if I can use an even newer version?

In general, maybe we should take a step back and talk about stable maintenance more generally? Seems like we are different levels of conservative here. I can offer to draw up a RFC of what I have in mind.
