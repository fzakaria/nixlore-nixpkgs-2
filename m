From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskellUpdates] Unblock stack for stackage lts-16.0
Date: Sun, 14 Jun 2020 14:16:16 +0000
Message-ID: <90263.rc439834385@nixpkgs.nixlore.dev>
In-Reply-To: <90263.patch.6723c692d60b@nixpkgs.nixlore.dev>
References: <90263@nixpkgs.nixlore.dev> <90263.patch.6723c692d60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90263#discussion_r439834385
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1484,4 +1484,8 @@ self: super: {
>      dhall = self.dhall_1_30_0;
>    };
>  
> +  # Stack
> +  x509-validation = dontCheck super.x509-validation;
> +  tls = dontCheck super.tls;

@dbaynard Thanks for taking the time to figure this out!  I know it can be tough working with nix.

Could you add a more descriptive error message here, so that the next time someone is looking through this they can hopefully figure out why these two things have been marked `dontCheck`?  Is it because the tests for `x509-validation` and `tls` try to access the network?

Once you update this comment I will merge this PR in.
