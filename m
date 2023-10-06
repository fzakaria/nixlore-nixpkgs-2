From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Fri, 06 Oct 2023 05:37:54 +0000
Message-ID: <258409.rc1348262955@nixpkgs.nixlore.dev>
In-Reply-To: <258409.patch.80aaa46d4c7d@nixpkgs.nixlore.dev>
References: <258409@nixpkgs.nixlore.dev> <258409.patch.80aaa46d4c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409#discussion_r1348262955
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24751,11 +24751,9 @@ with pkgs;
> [...]
> -  protobuf3_24 = callPackage ../development/libraries/protobuf/3.24.nix { };
> -  protobuf3_23 = callPackage ../development/libraries/protobuf/3.23.nix { };
> -  protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix {
> -    abseil-cpp = abseil-cpp_202103;
> -  };
> +  protobuf3_24 = protobuf_24;
> +  protobuf3_23 = protobuf_23;
> +  protobuf3_21 = protobuf_21;

These should be defined in `pkgs/top-level/aliases.nix`, and the packages that pin protobuf to a specific version should use the new attributes.
