From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Mon, 11 Jan 2021 17:31:09 +0000
Message-ID: <109013.rc555219389@nixpkgs.nixlore.dev>
In-Reply-To: <109013.rc555216859@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.rc555216859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r555219389
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isgx/default.nix b/pkgs/os-specific/linux/isgx/default.nix
> @@ -11,14 +11,22 @@ stdenv.mkDerivation rec {
>      hash = "sha256-zZ0FgCx63LCNmvQ909O27v/o4+93gefhgEE/oDr/bHw=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-compilation-on-5.8-kernel.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/intel/linux-sgx-driver/pull/120.diff";

@SuperSandro2000  There are multiple commits in the PR. Do you mean to specify multiple `fetchpatch`?
