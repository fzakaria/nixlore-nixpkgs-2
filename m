From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Sun, 05 Jul 2020 10:27:58 +0000
Message-ID: <91446.rc449861041@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc449003170@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc449003170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r449861041
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5212,7 +5210,7 @@ in {
>    protobuf = callPackage ../development/python-modules/protobuf {
>      disabled = isPyPy;
>      doCheck = !isPy3k;
> -    protobuf = pkgs.protobuf3_8;
> +    protobuf = pkgs.protobuf3_12;

My take is: let's get this into master/staging and fix breakages that might happen. If there are breakages, these should be fixed in upstream, but we'll never discover them if we stick to the old version of protobuf.
