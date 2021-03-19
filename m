From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Fri, 19 Mar 2021 16:29:19 +0000
Message-ID: <116937.rc597816475@nixpkgs.nixlore.dev>
In-Reply-To: <116937.patch.6c89e52a89d6@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev> <116937.patch.6c89e52a89d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#discussion_r597816475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -30,6 +31,16 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    ./templates.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteAllInPlace ./nbconvert/exporters/templateexporter.py
> +  '';
> +

I think converting it to do patches and substitute in once like here https://github.com/NixOS/nixpkgs/blob/883c55748fa03834d182aeef5336b0627095e074/pkgs/applications/audio/curseradio/default.nix#L20 would be a bit cleaner.
