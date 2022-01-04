From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:02:54 +0000
Message-ID: <140669.rc778353991@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778353991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/default.nix b/pkgs/tools/virtualization/nixos-nspawn/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  passthru.tests = { inherit (nixosTests) containers-next-imperative; };
> +
> +  doCheck = true;
> +  checkInputs = [ python3.pkgs.flake8 ];
> +  checkPhase = ''
> +    flake8 ./nixos-nspawn.py --max-line-length 130 \
> +      --ignore E722,W503
> +  '';

```suggestion
```
flake8 shouldn't be run in checkPhase like mypy because it tends to break the packages when flake8 is updated and they change some existing check or added a new one which happens from time to time even in minor releases.
