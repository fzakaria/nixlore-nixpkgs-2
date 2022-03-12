From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 12:08:04 +0000
Message-ID: <163612.rc825292443@nixpkgs.nixlore.dev>
In-Reply-To: <163612.patch.c16653f880db@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.patch.c16653f880db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825292443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sipp/default.nix b/pkgs/development/tools/misc/sipp/default.nix
> @@ -1,29 +1,30 @@
> [...]
>  
>    src = fetchurl {
> -    url = "https://github.com/SIPp/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> -    sha256 = "1fx1iy2n0m2kr91n1ii30frbscq375k3lqihdgvrqxn0zq8pnzp4";
> +    url =
> +      "https://github.com/SIPp/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-alYOg6/5gvMx3byt+zvVMMWJbNW3V91utoITPMhg7LE=";
>    };

```suggestion

  # https://github.com/SIPp/sipp/commit/55a1286a6c6170c0fd6fc92997caa7a1032df144
  postPatch = ''
    cp version.h src/version.h
  '';
```
