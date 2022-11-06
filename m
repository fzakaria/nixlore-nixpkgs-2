From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 06 Nov 2022 22:27:39 +0000
Message-ID: <133537.rc1014903343@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996694902@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996694902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1014903343
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix b/pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix
> @@ -35,6 +35,9 @@ python3Packages.buildPythonApplication rec {
>      ln -vst "${placeholder "out"}/lib/cups/filter/" "${placeholder "out"}/bin/rastertosag-gdi"
>      runHook postInstall
>    '';
> +  postFixup = ''
> +    gzip -9nv "${placeholder "out"}/share/cups/model/rastertosag-gdi"/*.ppd

> Yeah, that sounds reasonable. I added a hint in the release notes and will post a warning in discourse after it got merged.

Just a friendly reminder :)
