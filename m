From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Sat, 23 Jul 2022 21:37:19 +0000
Message-ID: <182418.rc928167284@nixpkgs.nixlore.dev>
In-Reply-To: <182418.rc928081001@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.rc928081001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r928167284
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alire-project/alire";
> +    description = "Ada LIbrary REpository";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ethindp ];

To clarify: `gnatboot` is the bootstrapping compiler, while `gnat`, which this package depends on, is the normal Ada compiler. It can target any platform GCC can target, so this is not actually a problem. We just need to configure cross-compiled builds of gnat on targets such as x86_64-darwin, and all will be fine. Linux can do the bulk of that, and if Linux is unable to build Mach-O executable images I can add in the native bootstrapping compiler for x86_64-darwin.
