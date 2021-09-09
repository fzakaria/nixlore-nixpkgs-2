From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 19:14:55 +0000
Message-ID: <137133.rc705626196@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705228691@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705228691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705626196
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  nativeBuildInputs = [ pkgs.makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/ $out/.bin-wrapped
> +    mv lnxrouter $out/.bin-wrapped/lnxrouter
> +    makeWrapper $out/.bin-wrapped/lnxrouter $out/bin/lnxrouter --prefix PATH : ${binPath}

Thanks, I had that before but the `--help` page uses the executable name to infer the name of the tool and when using `wrapProgram` it displays `.linux-router-wrapped` in the usage examples (see https://github.com/NixOS/nixpkgs/pull/137133/commits/5410b55ae7b808a83fd5196bd668e77ea3bfb095)
