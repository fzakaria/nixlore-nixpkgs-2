From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Thu, 04 Aug 2022 16:09:02 +0000
Message-ID: <181512.rc937989754@nixpkgs.nixlore.dev>
In-Reply-To: <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r937989754
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -8,9 +8,16 @@ https://dotnet.microsoft.com/download/dotnet
> [...]
> -  buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
> +  buildAttrs = {
> +    buildAspNetCore = attrs: buildDotnet (attrs // { type = "aspnetcore"; });
> +    buildNetRuntime = attrs: buildDotnet (attrs // { type = "runtime"; });
> +    buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
> +  };
> +
> +  ## Files in versions/ are generated automatically by print-hashes.sh ##

I think `print-hashes.sh` should be renamed to something along the lines of `update.sh`, now that its completely automatic. It doesn't just print the hashes anymore.
