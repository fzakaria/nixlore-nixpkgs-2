From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Mon, 10 May 2021 22:42:01 +0000
Message-ID: <118185.rc629728780@nixpkgs.nixlore.dev>
In-Reply-To: <118185.patch.caf6e184f978@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev> <118185.patch.caf6e184f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#discussion_r629728780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/num-utils/default.nix b/pkgs/tools/text/num-utils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  buildInputs = [ perl ];
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace "-o 0 -g 0" "" --replace "\$(RPMDIR)" ""
> +  '';
> +  makeFlags = [ "TOPDIR=${placeholder "out"}" "PERL=${perl}/bin/perl" ];

```suggestion
  postPatch = ''
    substituteInPlace Makefile --replace "-o 0 -g 0" "" --replace "\$(RPMDIR)" ""
  '';

  makeFlags = [
    "TOPDIR=${placeholder "out"}"
    "PERL=${perl}/bin/perl"
  ];
```
