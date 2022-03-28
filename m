From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy-bin: 1.0.56 -> 1.0.72
Date: Mon, 28 Mar 2022 14:37:45 +0000
Message-ID: <158365.rc836505554@nixpkgs.nixlore.dev>
In-Reply-To: <158365.patch.37af56dc3621@nixpkgs.nixlore.dev>
References: <158365@nixpkgs.nixlore.dev> <158365.patch.37af56dc3621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158365#discussion_r836505554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -1,48 +1,70 @@
> [...]
> +
> +let arch =
> +  { x86_64-linux = "x86_64";
> +    i686-linux = "i386";
> +    aarch64-linux = "aarch64";
> +    mipsel-linux = "mips64el";
> +  }.${stdenv.hostPlatform.system}
> +  or (throw "Unsupported platform ${stdenv.hostPlatform.system}");

```suggestion
let
  arch = {
    x86_64-linux = "x86_64";
    i686-linux = "i386";
    aarch64-linux = "aarch64";
    mipsel-linux = "mips64el";
  }.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
```
