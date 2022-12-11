From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Sun, 11 Dec 2022 23:07:47 +0000
Message-ID: <203997.rc1045313100@nixpkgs.nixlore.dev>
In-Reply-To: <203997.patch.daa50b9e94d0@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev> <203997.patch.daa50b9e94d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#discussion_r1045313100
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -63,5 +63,7 @@ with python3Packages; buildPythonApplication rec {
>      homepage = "https://posativ.org/isso/";
>      license = licenses.mit;
>      maintainers = with maintainers; [ fgaz ];
> +    # never built on aarch64-darwin since first introduction in nixpkgs

Remove, eval fail? I think stdenv is not in this scope, but I guess it is a bit weird with nodePackages
