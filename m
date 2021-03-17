From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juniper: init at 2.3.0
Date: Wed, 17 Mar 2021 08:13:07 +0000
Message-ID: <116576.rc595793343@nixpkgs.nixlore.dev>
In-Reply-To: <116576.patch.ddb3399c3ab9@nixpkgs.nixlore.dev>
References: <116576@nixpkgs.nixlore.dev> <116576.patch.ddb3399c3ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116576#discussion_r595793343
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ mono ];
> +
> +  installPhase = ''
> +    rm juniper # original script with regular Linux assumptions
> +    mkdir -p $out/bin
> +    cp -r ./* $out
> +    echo -e "#!/bin/sh\n\n${mono}/bin/mono $out/Juniper.exe \$@" > $out/bin/juniper
> +    chmod +x $out/bin/juniper

```suggestion
    makeWrapper ${mono}/bin/mono $out/bin/juniper \
      --add-flags "$out/Juniper.exe \$@"
```
