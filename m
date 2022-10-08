From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Sat, 08 Oct 2022 08:16:44 +0000
Message-ID: <194833.rc990609779@nixpkgs.nixlore.dev>
In-Reply-To: <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r990609779
X-GitHub-Login: rnhmjoj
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

This should be set to something like `unstable-2022-09-16`.
