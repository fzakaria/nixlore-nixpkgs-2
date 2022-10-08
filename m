From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Sat, 08 Oct 2022 20:22:39 +0000
Message-ID: <194833.rc990691553@nixpkgs.nixlore.dev>
In-Reply-To: <194833.rc990609779@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.rc990609779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r990691553
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -1,41 +1,60 @@
> [...]
>       Valid choices are qtwebengine (recommended) or qtwebkit.
>     '';
>  
> -in mkDerivationWith python3Packages.buildPythonApplication rec {
> +  buildPythonApplication = if isQt6 then python3Packages.buildPythonApplication else mkDerivationWith python3Packages.buildPythonApplication;
> +
>    pname = "qutebrowser";
>    version = "2.5.2";

done
