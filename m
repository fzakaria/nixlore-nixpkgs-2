From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Fri, 11 Feb 2022 12:04:11 +0000
Message-ID: <155108.rc804588356@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r804588356
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "trilinos";
> +  version = "12.12.1"; # Xyce 7.4 requires version 12.12.1
> +
> +  src = fetchurl {
> +    url = "https://github.com/trilinos/Trilinos/archive/refs/tags/${pname}-release-${lib.replaceStrings [ "." ] [ "-" ] version}.tar.gz";
> +    sha256 = "064ynimvsj17pvif8n990jr2al451mpwy9hpgr5242b3khrcax2l";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "trilinos";
    repo = "Trilinos";
    rev = "${pname}-release-${lib.replaceStrings [ "." ] [ "-" ] version}";
    sha256 = "sha256-Nqjr7RAlUHm6vs87a1P84Y7BIZEL0Vs/A1Z6dykfv+o=";
  };
```
