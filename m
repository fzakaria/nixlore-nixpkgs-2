From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: init at 0.6 & s6-networking bearssl backend
Date: Sun, 21 Mar 2021 19:48:04 +0000
Message-ID: <117136.rc598328254@nixpkgs.nixlore.dev>
In-Reply-To: <117136.patch.bee7f7cf7627@nixpkgs.nixlore.dev>
References: <117136@nixpkgs.nixlore.dev> <117136.patch.bee7f7cf7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117136#discussion_r598328254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bearssl/default.nix b/pkgs/development/libraries/bearssl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "bearssl";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://www.bearssl.org/bearssl-${version}.tar.gz";
> +    inherit sha256;
> +  };

```suggestion
stdenv.mkDerivation rec {
  pname = "bearssl";
  version = "0.6";

  src = fetchurl {
    url = "https://www.bearssl.org/bearssl-${version}.tar.gz";
    sha256 = "057zhgy9w4y8z2996r0pq5k2k39lpvmmvz4df8db8qa9f6hvn1b7";
  };
```
