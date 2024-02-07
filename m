From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: 4.0.3 -> 4.0.4
Date: Wed, 07 Feb 2024 15:51:04 +0000
Message-ID: <259343.rc1481698832@nixpkgs.nixlore.dev>
In-Reply-To: <259343.rc1475495667@nixpkgs.nixlore.dev>
References: <259343@nixpkgs.nixlore.dev> <259343.rc1475495667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259343#discussion_r1481698832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -67,6 +67,10 @@ python3Packages.buildPythonApplication rec {
>      runHook postCheck
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/soundconverter --prefix PYTHONPATH : "$PYTHONPATH"

Try replacing $PYTHONPATH with makePythonPath (eg https://github.com/NixOS/nixpkgs/pull/286846/files) or $out/${python.sitePackages}
