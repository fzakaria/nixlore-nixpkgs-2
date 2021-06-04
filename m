From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.9.1 -> 0.9.4
Date: Fri, 04 Jun 2021 15:06:00 +0000
Message-ID: <125653.rc645645866@nixpkgs.nixlore.dev>
In-Reply-To: <125653.patch.b21cebbfb22b@nixpkgs.nixlore.dev>
References: <125653@nixpkgs.nixlore.dev> <125653.patch.b21cebbfb22b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125653#discussion_r645645866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -38,22 +38,25 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> -  # Skip "edit" when running "cargo test", since this test case needs "cat" and "vim".
> -  # Skip "choose" when running "cargo test", since this test case needs "fzf".
> -  checkFlags = [ "--skip=choose" "--skip=edit" ];
> +  checkFlags = [
> +    "--skip=choose" # test case needs "cat" and "vim"
> +    "--skip=edit" # test case needs "fzf"

Can we add fzf, coreutils and vim to checkInputs?
