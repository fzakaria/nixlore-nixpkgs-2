From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipbuzz: init at 2.0.0
Date: Mon, 21 Jun 2021 09:25:24 +0000
Message-ID: <127536.rc655216898@nixpkgs.nixlore.dev>
In-Reply-To: <127536.rc654981704@nixpkgs.nixlore.dev>
References: <127536@nixpkgs.nixlore.dev> <127536.rc654981704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127536#discussion_r655216898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipbuzz/default.nix b/pkgs/tools/misc/clipbuzz/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  preBuild = "export HOME=$TMPDIR";
> +  installPhase = ''
> +    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
> +  '';
> +
> +  meta = with lib; {
> +    description = "Buzz on new X11 clipboard events";
> +    inherit (src.meta) homepage;

When I get around I am probably removing that from all files in nixpkgs. It is a nice little shortcut but while reviewing it is pretty tedious to visit the website.
