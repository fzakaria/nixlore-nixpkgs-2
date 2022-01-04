From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 00:27:01 +0000
Message-ID: <153364.rc777766012@nixpkgs.nixlore.dev>
In-Reply-To: <153364.patch.f3369c69773f@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev> <153364.patch.f3369c69773f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#discussion_r777766012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -1,91 +1,83 @@
> [...]
> -  + ''
> -    # For some reason there is no Microsoft.Common.tasks file
> -    # in ''${mono}/lib/mono/3.5 .
> -    substituteInPlace Pinta.Install.proj \
> -      --replace 'ToolsVersion="3.5"' 'ToolsVersion="4.0"' \
> -      --replace "/usr/local" "$out"
> +  preInstall = ''
> +    gappsWrapperArgs+=(

Maybe add a TODO comment so that we do not forget that it needs to be fixed in `buildDotnetModule`.
