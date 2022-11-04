From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.0.1 -> 4.8.3
Date: Fri, 04 Nov 2022 00:14:55 +0000
Message-ID: <198791.rc1013502676@nixpkgs.nixlore.dev>
In-Reply-To: <198791.patch.35b6a7722d34@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev> <198791.patch.35b6a7722d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791#discussion_r1013502676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -21,28 +21,29 @@ let
> [...]
> +  commit = "ca182b9fb51e2b1683d6e154ba5086fc7e8c3238";
>  
>    src = fetchFromGitHub {
>      owner = "cdr";
>      repo = "code-server";
>      rev = "v${version}";
> -    sha256 = "1s3dcmzlkyh7qfs3ai1p7dlp45iys0ax1fbxxz17p395pw9anrrl";
> +    fetchSubmodules = true;

Do we really need to do this? submodules are not known to be super reproducible
