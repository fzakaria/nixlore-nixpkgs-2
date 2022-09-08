From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:11:24 +0000
Message-ID: <190129.rc965877744@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965484599@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965484599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965877744
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +              "$p" ||:
> +            patchelf \
> +              --set-rpath "${binary-rpath}" \
> +              "$p" ||:
> +          fi
> +        done
> +        # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +        find -exec touch -t 198001010000.00 {} +

This one actually needs to be here, else it's trying to zip up files from `/nix/store` with incompatible mtimes.
