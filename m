From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 10 Aug 2022 14:34:57 +0000
Message-ID: <122608.rc942532799@nixpkgs.nixlore.dev>
In-Reply-To: <122608.patch.6cecfd8ad723@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.patch.6cecfd8ad723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r942532799
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -835,179 +835,161 @@ rec {
>        # this on, but tooling may disable this to insert the store paths more
>        # efficiently via other means, such as bind mounting the host store.
>        includeStorePaths ? true
> +    , # Pipeline used to produce docker layers. Defaults to popularity contest
> +      # algorithm.
> +      # WARNING!! this interface is highly experimental and subject to change.
> +      layeringPipeline ? null

> is comment next the function argument enough?

It's good enough.
