From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Wed, 14 Sep 2022 21:23:21 +0000
Message-ID: <191207.rc971308572@nixpkgs.nixlore.dev>
In-Reply-To: <191207.rc971048632@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev> <191207.rc971048632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#discussion_r971308572
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21191,7 +21191,10 @@ with pkgs;
>  
>    protobuf = protobuf3_19;
>  
> -  protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix { };
> +  # Versioning for protobuf changed scheme during 3.21.x releases
> +  # See: https://developers.google.com/protocol-buffers/docs/news/2022-05-06
> +  protobuf_21 = callPackage ../development/libraries/protobuf/21.nix { };
> +  protobuf3_21 = protobuf_21;

Upstream is currently publishing tags using the old and new model https://github.com/protocolbuffers/protobuf/tags.

In favor of removing: We haven't had a stable release with 3.21 in it yet, so not having it is just part of the pain of a rolling release.
In opposition to removing: Some out-of-tree people might already be using it, and having a hard eval failiure is a pretty awful experience. We should have an alias to reflect upstream behavior.
