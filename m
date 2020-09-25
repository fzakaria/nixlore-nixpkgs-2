From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.1.1 -> 1.2.0
Date: Fri, 25 Sep 2020 10:01:53 +0000
Message-ID: <98728.rc494883734@nixpkgs.nixlore.dev>
In-Reply-To: <98728.rc494879363@nixpkgs.nixlore.dev>
References: <98728@nixpkgs.nixlore.dev> <98728.rc494879363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98728#discussion_r494883734
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -51,8 +49,6 @@ buildGoModule rec {
>        --prefix PATH : ${stdenv.lib.makeBinPath [ fuse-overlayfs ]}
>    '';
>  
> -  passthru.tests.docker-tools = nixosTests.docker-tools;

Skopeo is actually used. There is an image which is pulled from the Docker registry. The `dockerTools.pullImage` function uses Skopeo to pull images and it is nice to test we can build images on top of such pulled images for instance.
