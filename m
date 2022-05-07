From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFirefox: handle binary wrappers
Date: Sat, 07 May 2022 18:39:28 +0000
Message-ID: <171985.rc867381859@nixpkgs.nixlore.dev>
In-Reply-To: <171985.rc867381499@nixpkgs.nixlore.dev>
References: <171985@nixpkgs.nixlore.dev> <171985.rc867381499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171985#discussion_r867381859
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -206,48 +206,50 @@ let
> [...]
> +          # Suffix the executable with -old, because -wrapped might already be used by the old wrapper.
> +          oldExe="$executablePrefix/.${applicationName}"-old
> +          mv "$executablePath" "$oldExe"
>          fi
> 
>          makeWrapper "$oldExe" \
> -          "$out/bin/${applicationName}${nameSuffix}" \
> +          "$executablePath${nameSuffix}" \

Ah, nice catch. This would have been a good use case for the recently introduced [`toShellVars`](https://github.com/NixOS/nixpkgs/pull/170583), but I ran into https://github.com/NixOS/nixpkgs/pull/171946 so I decided to leave the interpolations alone.
