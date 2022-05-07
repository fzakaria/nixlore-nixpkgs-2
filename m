From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFirefox: handle binary wrappers
Date: Sat, 07 May 2022 18:35:42 +0000
Message-ID: <171985.rc867381499@nixpkgs.nixlore.dev>
In-Reply-To: <171985.patch.863cdf8f097c@nixpkgs.nixlore.dev>
References: <171985@nixpkgs.nixlore.dev> <171985.patch.863cdf8f097c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171985#discussion_r867381499
X-GitHub-Login: vcunat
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

Nit: I'd suggest using braces on this line, so that concatenation with the expanded suffix can't happen whatever the suffix is.
