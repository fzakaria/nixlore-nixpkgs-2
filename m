From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Tue, 18 Aug 2020 17:16:09 +0000
Message-ID: <94537.rc472355894@nixpkgs.nixlore.dev>
In-Reply-To: <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r472355894
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pyspread-app/wrap-pyspread.nix b/pkgs/applications/misc/pyspread-app/wrap-pyspread.nix
> @@ -0,0 +1,79 @@
> [...]
> +    cp -r "${pyspread.outPath}/bin/." "$out/bin"
> +  '';
> +
> +  dontWrapQtApps = true;
> +  preFixup = (lib.strings.concatStrings [
> +    "pythonBinUsed="
> +    (lib.strings.optionalString (pythonBin != null) pythonBin)
> +    (lib.strings.optionalString (pythonBin == null) "${pythonWithDependencies.outPath}/bin")

no need for `outPath`
