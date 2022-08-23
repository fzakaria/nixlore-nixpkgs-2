From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-tools: init at 3.0.2
Date: Tue, 23 Aug 2022 10:53:11 +0000
Message-ID: <187997.rc952458402@nixpkgs.nixlore.dev>
In-Reply-To: <187997.patch.89ac27ffeb15@nixpkgs.nixlore.dev>
References: <187997@nixpkgs.nixlore.dev> <187997.patch.89ac27ffeb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187997#discussion_r952458402
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  doCheck = false;
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    ripe-atlas-cousteau
> +    ripe-atlas-sagan
> +    ujson
> +    sphinx
> +    sphinx_rtd_theme

Those are build time deps, to create the documentation. They should not be propagated.
