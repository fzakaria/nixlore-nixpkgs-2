From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Fri, 02 Oct 2020 07:50:36 +0000
Message-ID: <99319.rc498666095@nixpkgs.nixlore.dev>
In-Reply-To: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498666095
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "msglint-1.04";
> +  version = "1.04";
> +
> +  sourceRoot = ".";
> +
> +  src = fetchurl {
> +    url = "https://tools.ietf.org/tools/msglint/msglint-1.04.tar.gz";

You could use the `version` number from above within the URL. Therefore you must at first add `rec` between `mkDerivation` and the brace in line 3.

```suggestion
    url = "https://tools.ietf.org/tools/msglint/msglint-${version}.tar.gz";
```
