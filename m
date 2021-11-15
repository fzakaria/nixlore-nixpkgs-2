From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: 362.0.0 -> 365.0.0 and add update script
Date: Mon, 15 Nov 2021 17:34:50 +0000
Message-ID: <145346.rc749543742@nixpkgs.nixlore.dev>
In-Reply-To: <145346.rc747474892@nixpkgs.nixlore.dev>
References: <145346@nixpkgs.nixlore.dev> <145346.rc747474892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145346#discussion_r749543742
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -17,39 +17,15 @@ let
> [...]
> +  data = import ./data.nix { };
> +  sources = system:
> +    data.googleCloudSdkPkgs.${system} or (throw "Unsupported system: ${system}");
>  
>  in stdenv.mkDerivation rec {
>    pname = "google-cloud-sdk";
> -  version = "362.0.0";
> +  version = data.version;

other than this, the diff LGTM
