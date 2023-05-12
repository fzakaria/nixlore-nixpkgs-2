From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind2: 0.3.7 -> 0.3.10
Date: Fri, 12 May 2023 17:35:18 +0000
Message-ID: <231503.rc1192638894@nixpkgs.nixlore.dev>
In-Reply-To: <231503.rc1192627910@nixpkgs.nixlore.dev>
References: <231503@nixpkgs.nixlore.dev> <231503.rc1192627910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231503#discussion_r1192638894
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kind2/default.nix b/pkgs/development/compilers/kind2/default.nix
> @@ -1,33 +1,59 @@
> [...]
> -    sha256 = "sha256-ZG0BbGcjQBqeNTqfy7WweVHK7sUuKeQSsFi9KIsyIE4=";
> +    hash = "sha256-X2sjfYrSSym289jDJV3hNmcwyQCMnrabmGCUKD5wfdY=";
>    };
>  
> -  cargoSha256 = "sha256-j64L3HNk2r+MH9eDHWT/ARJ9DT4CchcuVxtIYYVsDxo=";
> +  cargoHash = "sha256-nWL2ss04tr93ViNmGBiLoBZZ4az1wuChbsKipcjK+/c=";
> +
> +  depsExtraArgs.postBuild =

this is patching a vendored dependency, so `cargoPatches` wouldn't work

I think I messed up something when I was trying to use `postPatch` initially, I've switched back to `postPatch` and it works now
