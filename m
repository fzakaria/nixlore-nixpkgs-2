From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockertools: fix buildLayeredImage nix-store permissions
Date: Thu, 30 Jul 2020 20:55:31 +0000
Message-ID: <94243.rc463265888@nixpkgs.nixlore.dev>
In-Reply-To: <94243.rc463247079@nixpkgs.nixlore.dev>
References: <94243@nixpkgs.nixlore.dev> <94243.rc463247079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94243#discussion_r463265888
X-GitHub-Login: adrian-gierakowski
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

As you said it’s not strictly necessary but I think it’s useful to have an example of how to do it and ideally with a comment explaining when one might need it.
