From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Sat, 06 Aug 2022 21:17:25 +0000
Message-ID: <181512.rc939576309@nixpkgs.nixlore.dev>
In-Reply-To: <181512.rc937989754@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.rc937989754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r939576309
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

Comment still needs to be updated
