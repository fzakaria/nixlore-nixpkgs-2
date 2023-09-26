From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 06:17:10 +0000
Message-ID: <257357.rc1336674505@nixpkgs.nixlore.dev>
In-Reply-To: <257357.r1643417782@nixpkgs.nixlore.dev>
References: <257357@nixpkgs.nixlore.dev> <257357.r1643417782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257357#discussion_r1336674505
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slurm-cli/default.nix b/pkgs/tools/networking/slurm-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  intallPhase = ''
> +    mkdir -p "$out/bin"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A generic network load monitor";
> +    homepage = "https://github.com/mattthias/slurm";
> +    license = licenses.gpl2;

gpl2 is deprecated, always use gpl2Plus or gpl2Only depending on the repo licensing.
in this case, they explicitly allow "any later version" in the source code headers (e.g. look at slurm.c), so:
```suggestion
    license = licenses.gpl2Plus;
```
