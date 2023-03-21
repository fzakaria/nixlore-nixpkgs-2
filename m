From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Tue, 21 Mar 2023 01:05:06 +0000
Message-ID: <191207.rc1142808947@nixpkgs.nixlore.dev>
In-Reply-To: <191207.rc971048632@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev> <191207.rc971048632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#discussion_r1142808947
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

Going to leave the "alias" in all-packages, as this aligns with upstream cutting tags on both `3.21` and `21.x`
