From: "gp2112" <gp2112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Thu, 08 Sep 2022 18:06:51 +0000
Message-ID: <190325.rc966271813@nixpkgs.nixlore.dev>
In-Reply-To: <190325.patch.b43605fb0312@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev> <190325.patch.b43605fb0312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#discussion_r966271813
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/merecat/default.nix b/pkgs/servers/http/merecat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "merecat";
> +  version = "2.31";
> +
> +  src = fetchzip {
> +    url = "ftp://ftp.troglobit.com/merecat/merecat-${version}.tar.xz";

Have you considered to use http through github instead of ftp?
[It is quite faster](https://asciinema.org/a/FrJBcWQbXwSOlKmpEyz0Imceq) :)

```suggestion
    url = "https://github.com/troglobit/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
```
