From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Fri, 09 Oct 2020 10:21:09 +0000
Message-ID: <98917.rc502332358@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502332358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # we need to run this to prebuild the chelper.
> +  postBuild = "python2 ./chelper/__init__.py";
> +
> +  # NB: We don't move the main entry point into `/bin`, or even symlink it,
> +  # because it uses relative paths to find necessary modules. We could wrap but
> +  # this is used 99% of the time as a service, so it's not worth the effort.
> +  installPhase = ''
> +    mkdir -p $out/lib

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`. Tho
