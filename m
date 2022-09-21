From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.400 -> 6.0.401
Date: Wed, 21 Sep 2022 14:36:26 +0000
Message-ID: <191962.rc976594873@nixpkgs.nixlore.dev>
In-Reply-To: <191962.patch.a9fc578fe7ee@nixpkgs.nixlore.dev>
References: <191962@nixpkgs.nixlore.dev> <191962.patch.a9fc578fe7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191962#discussion_r976594873
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -297,17 +297,32 @@ Examples:
> [...]
> +            buildAspNetCore = { ... }: {}; \
> +            buildNetSdk = { ... }: {}; \
> +            buildNetRuntime = { version, ... }: version; \
> +            icu = null; }).runtime_${major_minor_underscore}" | jq -r)
> +
> +        if [[ "$current_version" == "$runtime_version" ]]; then
> +            echo "Nothing to update."
> +            exit 0

`0` is the default
```suggestion
            exit
```
