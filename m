From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockertools: fix buildLayeredImage nix-store permissions
Date: Thu, 30 Jul 2020 20:17:55 +0000
Message-ID: <94243.rc463247079@nixpkgs.nixlore.dev>
In-Reply-To: <94243.patch.f5db415e2f75@nixpkgs.nixlore.dev>
References: <94243@nixpkgs.nixlore.dev> <94243.patch.f5db415e2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94243#discussion_r463247079
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -382,4 +382,40 @@ rec {
>      contents = pkgs.bashInteractive;
>    };
>  
> +  # buildLayeredImage with unprivileged user
> +  bashLayeredWithUser =
> +  let
> +    nonRootShadowSetup = { user, uid, gid ? uid }: with pkgs; [

Do we need to set up `/etc/shadow` to spin up the container? AFAIK it should work without until something tries to lookup the user information, which is not the case in this test case. 

It should make the test case a lot smaller to remove `nonRootShadowSetup`.
