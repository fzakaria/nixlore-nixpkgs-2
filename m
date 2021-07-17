From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: 0.4.0 -> 0.4.1
Date: Sat, 17 Jul 2021 22:44:19 +0000
Message-ID: <130508.rc671752188@nixpkgs.nixlore.dev>
In-Reply-To: <130508.patch.e96c9688310a@nixpkgs.nixlore.dev>
References: <130508@nixpkgs.nixlore.dev> <130508.patch.e96c9688310a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130508#discussion_r671752188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -7,27 +7,19 @@ let
> [...]
>      extraPostFetch = ''
>        echo $(stat -c %Y $out) > $out/.timestamp
>      '';
>    };
>  
> -  patches = [
> -    # Fix input_type regex for macOS systems: https://github.com/msteen/nix-prefetch/pull/24
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
