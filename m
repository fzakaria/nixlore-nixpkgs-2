From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Fri, 15 Jul 2022 00:39:36 +0000
Message-ID: <180865.rc921715452@nixpkgs.nixlore.dev>
In-Reply-To: <180865.patch.a8b27f7fd36d@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.patch.a8b27f7fd36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r921715452
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-RpnMs9DqcbK/gLDH5x3/DvxodJb4tR76Yk8SbYtIkV4=";
> +  };
> +
> +  # this is not a standard `configure`
> +  configurePhase = ''
> +    patchShebangs .
> +    ./configure
> +  '';

```suggestion
  # this is not a standard Autotools-like `configure` script
  dontAddPrefix = true;
  
  preConfigure = ''
    patchShebangs configure
  '';
```
