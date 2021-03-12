From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderizer: 2.0.9 -> 2.0.12
Date: Fri, 12 Mar 2021 01:03:44 +0000
Message-ID: <115849.rc592838622@nixpkgs.nixlore.dev>
In-Reply-To: <115849.rc592699080@nixpkgs.nixlore.dev>
References: <115849@nixpkgs.nixlore.dev> <115849.rc592699080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115849#discussion_r592838622
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/renderizer/default.nix b/pkgs/development/tools/renderizer/default.nix
> @@ -2,18 +2,20 @@
> [...]
> -    sha256 = "1bip12pcn8bqgph7vd7bzzadwbyqh80fx7gqciv9fchycwsj04rf";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ji+wTTXLp17EYRIjUiVgd33ZeBdT8K2O8R2Ejq2Ll5I=";
>    };
>  
> -  vendorSha256 = "13z357ww4j5bmmy8ag6d6gd5b2dib8kby73q8317pqnqzaxrrbcj";
> +  buildFlagsArray = [
> +    "-ldflags=-X main.version=${version} -X main.commitHash=${src.rev} -X main.date=19700101T000000"

thanks. done.
