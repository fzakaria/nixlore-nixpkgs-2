From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carps-cups: init at unstable-2018-03-05
Date: Mon, 18 Jan 2021 11:04:27 +0000
Message-ID: <107313.rc559485571@nixpkgs.nixlore.dev>
In-Reply-To: <107313.patch.795ecae08649@nixpkgs.nixlore.dev>
References: <107313@nixpkgs.nixlore.dev> <107313.patch.795ecae08649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107313#discussion_r559485571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/carps-cups/default.nix b/pkgs/misc/cups/drivers/carps-cups/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "18d80d1d6f473dd9132e4b6d8b5c592c74982f17";
> +    sha256 = "0mjj9hs5lqxi0qamgb4sxfz4fvf7ggi66bxd37bkz3fl0g9xff70";
> +  };
> +
> +  buildPhase = ''
> +    export CUPS_DATADIR="${cups}/share/cups"
> +    make
> +  '';

```suggestion
  preBuild = ''
    export CUPS_DATADIR="${cups}/share/cups"
  '';
```
