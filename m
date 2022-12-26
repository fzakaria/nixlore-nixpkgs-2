From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Mon, 26 Dec 2022 21:07:00 +0000
Message-ID: <207812.rc1057344819@nixpkgs.nixlore.dev>
In-Reply-To: <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1057344819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deepgit";
> +  version = "4.3";
> +
> +  src = fetchurl {
> +    url = "https://www.syntevo.com/downloads/${pname}/${pname}-linux-${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.gz";

```suggestion
    url = "https://www.syntevo.com/downloads/deepgit/deepgit-linux-${lib.replaceStrings [ "." ] [ "_" ] version}.tar.gz";
```
