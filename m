From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 17:19:06 +0000
Message-ID: <121402.rc624538637@nixpkgs.nixlore.dev>
In-Reply-To: <121402@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r624538637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i2c-tools/python.nix b/pkgs/os-specific/linux/i2c-tools/python.nix
> @@ -0,0 +1,23 @@
> [...]
> +, pkgs
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "i2c-tools";
> +  version = pkgs.i2c-tools.version;
> +
> +  src = pkgs.i2c-tools.src;

```suggestion
  inherit (i2c-tools) version src;
```
