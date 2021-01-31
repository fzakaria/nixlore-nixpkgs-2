From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich: 3.2.2 -> 3.4.1
Date: Sun, 31 Jan 2021 14:31:52 +0000
Message-ID: <111453.rc567434704@nixpkgs.nixlore.dev>
In-Reply-To: <111453.rc567433651@nixpkgs.nixlore.dev>
References: <111453@nixpkgs.nixlore.dev> <111453.rc567433651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111453#discussion_r567434704
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -1,24 +1,50 @@
> [...]
>      url = "https://www.mpich.org/static/downloads/${version}/mpich-${version}.tar.gz";
> -    sha256 = "1farz5zfx4cd0c3a0wb9pgfypzw0xxql1j1294z1sxslga1ziyjb";
> +    sha256 = "09wpfw9lsrc84vcmfw94razd4xv4znx4mmg7rqmljvgg0jc96dl8";
>    };
>  
> +  patches = [
> +    # Reverts an upstream change that causes json-c test to fail
> +    ./jsonc-test.patch

Unfortunately not. The paths needed to be modified to match the mpich sub directory.
