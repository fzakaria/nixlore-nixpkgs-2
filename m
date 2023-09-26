From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 06:24:18 +0000
Message-ID: <257357.rc1336680061@nixpkgs.nixlore.dev>
In-Reply-To: <257357.r1643417782@nixpkgs.nixlore.dev>
References: <257357@nixpkgs.nixlore.dev> <257357.r1643417782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257357#discussion_r1336680061
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slurm-cli/default.nix b/pkgs/tools/networking/slurm-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A generic network load monitor";
> +    homepage = "https://github.com/mattthias/slurm";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.mikaelfangel ];

```suggestion
    maintainers = [ maintainers.mikaelfangel ];
    mainProgram = "slurm";
```

`meta.mainProgram` should be set to the name of the main binary, when there is one
