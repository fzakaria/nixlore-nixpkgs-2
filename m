From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosfstools: fix build failure in darwin
Date: Mon, 09 May 2022 16:33:50 +0000
Message-ID: <172212.rc868203713@nixpkgs.nixlore.dev>
In-Reply-To: <172212.patch.827200182031@nixpkgs.nixlore.dev>
References: <172212@nixpkgs.nixlore.dev> <172212.patch.827200182031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172212#discussion_r868203713
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dosfstools/default.nix b/pkgs/tools/filesystems/dosfstools/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-2gxB0lQixiHOHw8uTetHekaM57fvUd9zOzSxWnvUz/c=";
>    };
>  
> +  patches = [
> +    # Backport from master - 2022-05-09 - otavio

I would much prefer to have this rewritten as:

```suggestion
    # macOS build fixes backported from master
    # TODO: remove on the next release
