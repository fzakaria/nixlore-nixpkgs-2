From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 15:02:56 +0000
Message-ID: <172736.rc872497155@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872055644@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872055644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872497155
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +            nobody:x:65534:65534:Nobody:/:/noshell
> +          '';
> +          group = ''
> +            root:x:0:
> +            nixbld:!:${toString gid}:
> +            nogroup:x:65534:
> +          '';
> +          passAsFile = [ "passwd" "group" ];

Implemented that!
