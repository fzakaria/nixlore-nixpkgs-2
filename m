From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Thu, 25 Feb 2021 03:30:49 +0000
Message-ID: <113177.rc582496450@nixpkgs.nixlore.dev>
In-Reply-To: <113177.rc576608849@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev> <113177.rc576608849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#discussion_r582496450
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dirdiff/default.nix b/pkgs/tools/text/dirdiff/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  # If we don't create the directories ourselves, then 'make install' creates
> +  # files named 'bin' and 'lib'.
> +  preInstall = ''
> +    mkdir -p $out/bin $out/lib
> +  '';
> +  installFlags = [ "BINDIR=\${out}/bin" "LIBDIR=\${out}/lib" ];

Interesting, I hadn't seen this magic function, thanks!  In grepping Nixpkgs it seems like `$(out)` is the preferred syntax for interpolating into `installFlags`, do you mind if I use that?
