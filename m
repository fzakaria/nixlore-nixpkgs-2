From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: init at 2.2.0
Date: Thu, 23 Sep 2021 19:21:30 +0000
Message-ID: <138975.rc715086528@nixpkgs.nixlore.dev>
In-Reply-To: <138975.rc714300224@nixpkgs.nixlore.dev>
References: <138975@nixpkgs.nixlore.dev> <138975.rc714300224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138975#discussion_r715086528
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sydbox/default.nix b/pkgs/os-specific/linux/sydbox/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  configureFlags = if installTests then [
> +    "--enable-installed-tests"
> +    "--libexecdir=${placeholder "installedTests"}/libexec"
> +  ] else [
> +    "--disable-installed-tests"
> +  ]
> +  ++ (if debugBuild then [ "--enable-debug" ] else [ "--disable-debug" ]);

The default is not to enable installed tests and to disable debug builds. I modified the code accordingly.
