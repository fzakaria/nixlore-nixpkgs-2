From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pilkit: 2.0 -> unstable-2022-02-17
Date: Tue, 26 Apr 2022 09:45:03 +0000
Message-ID: <170267.rc858511743@nixpkgs.nixlore.dev>
In-Reply-To: <170267.rc858103870@nixpkgs.nixlore.dev>
References: <170267@nixpkgs.nixlore.dev> <170267.rc858103870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170267#discussion_r858511743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
> @@ -29,16 +31,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  ] ++ (with python3Packages; [
> +  ] ++ (with python3.pkgs; [
>      pytestCheckHook
>    ]);
>  
> -  makeWrapperArgs = [ "--prefix PATH : ${ffmpeg}/bin" ];
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${ffmpeg}/bin"

Thanks, updated.
