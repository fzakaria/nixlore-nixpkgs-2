From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: delete
Date: Wed, 14 Oct 2020 16:13:20 +0000
Message-ID: <100495.rc504803925@nixpkgs.nixlore.dev>
In-Reply-To: <100495.patch.63caecee7d9a@nixpkgs.nixlore.dev>
References: <100495@nixpkgs.nixlore.dev> <100495.patch.63caecee7d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100495#discussion_r504803925
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16913,15 +16913,9 @@ in
> [...]
> -  };
> +  riak-cs = throw "riak-cs is not maintained anymore";
>  
> -  stanchion = callPackage ../servers/nosql/riak-cs/stanchion.nix {
> -    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
> -    erlang = erlang_basho_R16B02;
> -  };
> +  stanchion = throw "Stanchion was part of riak-cs which is not maintained anymore";

I think it's more common to move removed packages to `pkgs/top-level/aliases.nix`
