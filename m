From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Tue, 19 Jan 2021 17:19:28 +0000
Message-ID: <100171.rc560347959@nixpkgs.nixlore.dev>
In-Reply-To: <100171@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#discussion_r560347959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gofer/default.nix b/pkgs/development/compilers/gofer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    substituteInPlace $out/bin/goferc \
> +      --replace '/home/staff/ian/gofer/lib/' '$out/lib/'
> +      --replace '/usr/local/lib/Gofer/' $out/bin/
> +  '';
> +
> +  hardeningDisable = [ "format" ];
> +
> +  src = fetchurl {

I think we can use fetchzip here to remove the unpack phase.
