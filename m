From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 02 Jul 2020 14:59:20 +0000
Message-ID: <91446.rc449064408@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc449003170@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc449003170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r449064408
X-GitHub-Login: FRidh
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

Yes, in case of *libraries*, you are correct. We need to balance this. Thus, that also means, if one or a few packages are extremely slow updating, we may need to reconsider whether they should be part of Nixpkgs.
