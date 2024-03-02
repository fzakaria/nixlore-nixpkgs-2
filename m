From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Sat, 02 Mar 2024 01:54:13 +0000
Message-ID: <260094.rc1509814117@nixpkgs.nixlore.dev>
In-Reply-To: <260094.rc1477141327@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev> <260094.rc1477141327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#discussion_r1509814117
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -28,13 +38,13 @@ in
> [...]
> +  version = "r178";
>  
>    src = fetchFromGitHub {
>      owner = "macvim-dev";
>      repo = "macvim";
> -    rev = "snapshot-172";
> -    sha256 = "sha256-LLLQ/V1vyKTuSXzHW3SOlOejZD5AV16NthEdMoTnfko=";
> +    rev = "release-178";

Are you proposing that this should use `finalAttrs` and programmatically change `r###` into `release-###`, so someone overriding the version to `r179` will automatically update the rev too? Or do you just not like that the `178` is duplicated? I'm partial to the idea that changing the version changes the rev too, but that requires defining what happens if someone overrides the version to something that doesn't match `r###`.
