From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Fri, 13 Aug 2021 19:53:28 +0000
Message-ID: <130824.rc688747447@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r688747447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +}:
> +
> +let arch = {
> +  x86_64-linux = "x86_64";
> +  i686-linux = "i386";
> +  aarch64-linux = "aarch64";
> +  mipsel-linux = "mips64el";
> +}.${stdenv.hostPlatform.system};

```suggestion
}.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
```
