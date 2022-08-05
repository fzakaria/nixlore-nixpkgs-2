From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Fri, 05 Aug 2022 13:37:48 +0000
Message-ID: <181512.rc938824325@nixpkgs.nixlore.dev>
In-Reply-To: <181512.rc937981213@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.rc937981213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r938824325
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/print-hashes.sh b/pkgs/development/compilers/dotnet/print-hashes.sh
> @@ -46,11 +46,117 @@ platform_sources () {
> [...]
> +      };"
>      done
>      echo "    };"
>  }
>  
> +sdk_packages () {
> +    local version=$1
> +    local pkgs=( \

Unfortunately, I didn't find any canonical source of those internal packages. It would propably require delving deeply into the .NET source code to find a list of all the packages that can be added like that.

This list came from seeing what is commonly added to projects, and searching Nuget.org for "internal projects"
