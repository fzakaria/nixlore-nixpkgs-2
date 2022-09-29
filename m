From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Thu, 29 Sep 2022 13:06:39 +0000
Message-ID: <191207.rc983519728@nixpkgs.nixlore.dev>
In-Reply-To: <191207.rc971048632@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev> <191207.rc971048632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#discussion_r983519728
X-GitHub-Login: mweinelt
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

Aliases only delay a hard failure introduced by the throw migration. At some point someone will have an eval failure as it stands.
