From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Store the customisation layer as a tarball
Date: Sat, 15 Aug 2020 00:58:06 +0000
Message-ID: <95409.rc470917810@nixpkgs.nixlore.dev>
In-Reply-To: <95409.rc470561054@nixpkgs.nixlore.dev>
References: <95409@nixpkgs.nixlore.dev> <95409.rc470561054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95409#discussion_r470917810
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -718,28 +718,41 @@ rec {
> [...]
>  
> -      # NOTE: the `closures` parameter is a list of closures to include.
> -      # The TOP LEVEL store paths themselves will never be present in the
> -      # resulting image. At this time (2020-06-18) none of these layers
> -      # are appropriate to include, as they are all created as
> -      # implementation details of dockerTools.
> -      closures = [ baseJson contentsEnv ];
> +      closures = [ baseJson ] ++ contentsList;

Makes sense, thanks!
