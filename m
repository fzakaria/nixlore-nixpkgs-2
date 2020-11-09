From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: 3.9.2 -> 3.10.0
Date: Mon, 09 Nov 2020 15:22:23 +0000
Message-ID: <103190.rc519894268@nixpkgs.nixlore.dev>
In-Reply-To: <103190.patch.f3ba4b1bcd91@nixpkgs.nixlore.dev>
References: <103190@nixpkgs.nixlore.dev> <103190.patch.f3ba4b1bcd91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103190#discussion_r519894268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
> @@ -1,8 +1,9 @@
>  { lib, stdenv, fetchurl, writeText, plugins ? [ ] }:
>  
>  let
> -  version = "3.9.2";
> -  stableVersion = builtins.substring 0 2 (builtins.replaceStrings ["."] [""] version);
> +  version = "3.10";
> +  stableVersion = #builtins.substring 0 2 (builtins.replaceStrings ["."] [""] version);
> +    lib.concatStrings (lib.take 2 (lib.splitVersion version));

```suggestion
  stableVersion = lib.concatStrings (lib.take 2 (lib.splitVersion version));
```
