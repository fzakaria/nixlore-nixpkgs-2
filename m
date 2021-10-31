From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Sun, 31 Oct 2021 21:09:39 +0000
Message-ID: <143874.rc739876562@nixpkgs.nixlore.dev>
In-Reply-To: <143874.patch.1217a4250ef9@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.patch.1217a4250ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r739876562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/default.nix b/pkgs/development/python-modules/panda3d/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +in buildPythonPackage rec {
> +  pname = "panda3d";
> +
> +  inherit version;
> +
> +  format = "wheel";
> +
> +  src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;

```suggestion
  src = fetchurl (import ./binary-hashes.nix version)."${stdenv.system}-${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}" or (throw "Unsupported system";);
```

maybe make it multiline.
