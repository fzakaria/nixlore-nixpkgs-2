From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Wed, 21 Sep 2022 17:04:34 +0000
Message-ID: <190682.rc976786990@nixpkgs.nixlore.dev>
In-Reply-To: <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r976786990
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    export CPPFLAGS="-I${lib.getDev libmysqlclient}/include/mysql"
> +    export LDFLAGS="-L${libmysqlclient}/lib/mysql"
> +  '';
> +
> +  installTargets = [ "install-driver" "install-utils" "install-headers" ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/"; cp -v ../COPYRIGHT $out/share/;

```suggestion
    mkdir -p "$out/share/"
    cp -v ../COPYRIGHT $out/share/
```
