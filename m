From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:56:54 +0000
Message-ID: <217229.rc1112181889@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112139631@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112139631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112181889
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A package manager for the Zig programming language";
> +    homepage = "https://github.com/nektro/zigmod";
> +    changelog = "https://github.com/nektro/zigmod/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ paveloom ];
> +    platforms = platforms.all;

I would like to do a similar thing that `ncdu` did [here](https://github.com/NixOS/nixpkgs/pull/214630). That is, it's broken only because of Zig being broken, not the package itself. If someone fixes Zig on Darwin, this package will automatically stop being broken on Darwin. Otherwise, a separate PR would be required.

I think of this as a package "inheriting" breakage. I'm okay with changing it to Unix, though, just requesting for an opinion / permission here.
