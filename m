From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Sat, 22 May 2021 15:18:21 +0000
Message-ID: <123716.rc637415843@nixpkgs.nixlore.dev>
In-Reply-To: <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r637415843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/1config/default.nix b/pkgs/tools/misc/1config/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "1m2fjfr1ywqg2hkgng1kh2m5f45ydyb5fnhpk8ww0q06r8nzsk62";
> +  };
> +
> +  buildPhase = ''
> +    export LEIN_HOME="./.lein"
> +    make build
> +    make package
> +  '';

```suggestion
  preBuild = ''
    export LEIN_HOME="./.lein"
  '';

  makeFlags = [ "build" "package" ];
```
