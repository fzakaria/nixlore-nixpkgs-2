From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql.pkgs.citus: init at 11.3.0
Date: Thu, 18 Jan 2024 23:46:47 +0000
Message-ID: <235441.rc1458096033@nixpkgs.nixlore.dev>
In-Reply-To: <235441.patch.184a55e674dd@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev> <235441.patch.184a55e674dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441#discussion_r1458096033
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "citus";
> +  version = "11.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "citusdata";
> +    repo   = "citus";
> +    rev    = "v${version}";

Consider using the `finalAttrs` pattern

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "citus";
  version = "11.3.0";

  src = fetchFromGitHub {
    owner  = "citusdata";
    repo   = "citus";
    rev    = "v${finalAttrs.version}";
```
