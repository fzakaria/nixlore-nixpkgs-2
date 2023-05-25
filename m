From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildDotnetModule: support ReadyToRun and native binaries inside nuget files
Date: Thu, 25 May 2023 19:38:03 +0000
Message-ID: <233422.rc1205935092@nixpkgs.nixlore.dev>
In-Reply-To: <233422.patch.29e770e0ebd3@nixpkgs.nixlore.dev>
References: <233422@nixpkgs.nixlore.dev> <233422.patch.29e770e0ebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233422#discussion_r1205935092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -41,10 +39,33 @@ EOF
> [...]
> +            patchelf \
> +                --add-needed libicui18n.so \
> +                --add-needed libicuuc.so \
> +                --add-needed libz.so \
> +                --add-needed libssl.so \
> +                "$binary"
> +
> +            patchelf --set-rpath "@libPath@" "$binary"

Can we combine those 3 commands into one?
