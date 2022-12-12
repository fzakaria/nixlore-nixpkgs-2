From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Mon, 12 Dec 2022 19:55:22 +0000
Message-ID: <203997.rc1046330694@nixpkgs.nixlore.dev>
In-Reply-To: <203997.rc1045313100@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev> <203997.rc1045313100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#discussion_r1046330694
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

No, this is not an eval fail. I just missed that stdenv was inherited and was distracted by isso being marked as 'changed' by ofborg.
