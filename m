From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.3.2 -> 3.14.12
Date: Thu, 31 Dec 2020 14:32:56 +0000
Message-ID: <107897.rc550494928@nixpkgs.nixlore.dev>
In-Reply-To: <107897.patch.63faa127df5b@nixpkgs.nixlore.dev>
References: <107897@nixpkgs.nixlore.dev> <107897.patch.63faa127df5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107897#discussion_r550494928
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
> @@ -1,19 +1,21 @@
> [...]
> +  version = "3.4.12";
> +  name = "${pname}-${version}";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/vassalengine/${name}-linux.tar.bz2";
> -    sha256 = "1abhlkl27gyfa1lghvv76xa6ks5hiwv2s9wb9ddadm0m07f87n1w";
> +  src = fetchzip {
> +    url = "https://github.com/vassalengine/vassal/releases/download/${version}/${pname}-linux.tar.bz2";

This does not appear to the the right link:

```
builder for '/nix/store/5mw82j19kbzrz7lvifgf81i032lqvn5y-source.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/vassalengine/vassal/releases/download/3.4.12/VASSAL-linux.tar.bz2
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download source from any mirror
cannot build derivation '/nix/store/a0m5yywi3mi6p7rwj2xkf4aa53wxcdzf-VASSAL-3.4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bj7q2mxbr078s2s4sp946fh8dp89h9xs-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 119 copied (1041.6 MiB), 484.3 MiB DL]
error: build of '/nix/store/bj7q2mxbr078s2s4sp946fh8dp89h9xs-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/107897
1 package failed to build:
vassal
```

If I check the releases under GitHub then I see a different link:
https://github.com/vassalengine/vassal/archive/3.4.12.tar.gz
