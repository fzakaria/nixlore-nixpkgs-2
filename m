From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Fri, 27 May 2022 00:37:25 +0000
Message-ID: <174759.rc883185738@nixpkgs.nixlore.dev>
In-Reply-To: <174759.patch.c035336c8d6f@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.patch.c035336c8d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r883185738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
> @@ -0,0 +1,83 @@
> [...]
> +stdenv.mkDerivation rec {
> +  inherit pname version src postInstall;
> +
> +  nativeBuildInputs = [
> +    python3
> +    pkg-config
> +    hexdump
> +  ] ++ attrs.nativeBuildInputs or [ ];

```suggestion
  ] ++ nativeBuildInputs;
```
There is a default in the inputs
