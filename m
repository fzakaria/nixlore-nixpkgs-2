From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange, taler-merchant: init at 0.8.1, 0.8.0
Date: Sun, 07 Mar 2021 01:07:15 +0000
Message-ID: <115292.rc588953865@nixpkgs.nixlore.dev>
In-Reply-To: <115292.patch.0d3c3ddcd0af@nixpkgs.nixlore.dev>
References: <115292@nixpkgs.nixlore.dev> <115292.patch.0d3c3ddcd0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115292#discussion_r588953865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    stdenv.mkDerivation (extraAttrs // {
> +      inherit pname version;
> +      src = fetchurl {
> +        url = "http://mirror.rit.edu/gnu/taler/${pname}-${version}.tar.gz";
> +        inherit sha256;
> +      };
> +      enableParallelBuilding = true;
> +      meta = with lib; {

```suggestion
      inherit pname version;

      src = fetchurl {
        url = "http://mirror.rit.edu/gnu/taler/${pname}-${version}.tar.gz";
        inherit sha256;
      };

      enableParallelBuilding = true;

      meta = with lib; {
```
