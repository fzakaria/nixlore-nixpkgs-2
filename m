From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 13:40:00 +0000
Message-ID: <119942.rc620306359@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc620294711@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc620294711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r620306359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -23,4 +23,6 @@ stdenv.mkDerivation rec {
>      maintainers = [ maintainers.eelco ];
>      platforms = platforms.all;
>    };
> -}
> +
> +  passthru.tests.run = callPackage ./test.nix { hello = this; };

That way you'll be testing the un-overridden version if you use `overrideAttrs`.

```
nix-instantiate --expr '((import ./. {}).phoronix-test-suite.overrideAttrs (o: { dontBuild = true; })).tests.simple-execution' '(import ./. {}).phoronix-test-suite.tests.simple-execution'
/nix/store/aj6lv43p8hlkhlbd6klljgami4cb48qv-phoronix-test-suite-tests.drv
/nix/store/aj6lv43p8hlkhlbd6klljgami4cb48qv-phoronix-test-suite-tests.drv
```

So, same test although the first one had `overrideAttrs` applied to it. Should have been different.
