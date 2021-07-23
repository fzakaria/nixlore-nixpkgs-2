From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 23 Jul 2021 14:23:46 +0000
Message-ID: <119638.rc675604549@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc675472248@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc675472248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r675604549
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  installPhase = ''
> +    approot="$(dirname $(dirname $(find -path '*/appinfo/info.xml' | head -n 1)))"
> +
> +    if [ -d "$approot" ];
> +    then
> +      mv "$approot/" $out
> +      chmod -R g-w $out

I've been experimenting with this a bit, and it seems that I even need:
```suggestion
      chmod -R a-w $out
```

For the tasks app (since its most recent version)
