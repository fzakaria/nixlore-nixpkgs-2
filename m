From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 13:44:30 +0000
Message-ID: <189977.rc1022803811@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014365695@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014365695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022803811
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -24,16 +15,45 @@ let
> [...]
>        mkdir $out
>        cp -r System usr $out/
>      '';
> +  };
>  
> -    passthru = {
> -      inherit version;
> +  CLTools_Executables = mkSusDerivation {

Not necessary, but I'm not sure where else it'd belong. It can be a separate expression in a file in `pkgs/development/compilers/swift/compiler/`, but that seems out of place. Especially if we later find another use for it.

I was hoping we could also update these together and sourced from the same sucatalog, to prevent drift we later don't understand.

On the other hand, if we're going to use this as a template for newer SDKs, we'll have cruft in there that's not necessary right now. CLTools is only used from the SDK version the Swift compiler happens to use.
