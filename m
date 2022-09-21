From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hmm: Adds h-m-m.
Date: Wed, 21 Sep 2022 08:51:36 +0000
Message-ID: <191826.rc976232008@nixpkgs.nixlore.dev>
In-Reply-To: <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev> <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826#discussion_r976232008
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    url = "https://github.com/nadrad/h-m-m.git";
> +    rev = "ecf74433844e5542f78f64f8a79807818743adff";
> +  };
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r h-m-m $out/bin/h-m-m

This is just from my understanding of the git repo, I'm not sure this will work at all
```suggestion
    cp $src/h-m-m $out/bin
```
Or maybe this might work wihout the postFixup lines
```nix
    cp $src/h-m-m $out/lib
    echo -e "#!/bin/sh\nphp $out/lib/h-m-m \"$@\"" > $out/bin
```
