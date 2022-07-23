From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Sat, 23 Jul 2022 18:24:45 +0000
Message-ID: <182418.rc928151680@nixpkgs.nixlore.dev>
In-Reply-To: <182418.rc928081001@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.rc928081001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r928151680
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

I don't see the necessity of this. The package can be built on any platform; it is only the dependencies (gnatboot in particular) that limit where it can be built and run, and hopefully we can remove that barrier in the future. And I may already have a solution, though I can't test it. But I'll see about sending a PR sometime soon after this is approved.
