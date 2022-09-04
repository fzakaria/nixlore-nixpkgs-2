From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: init at 0.5.2
Date: Sun, 04 Sep 2022 12:49:42 +0000
Message-ID: <188584.rc962308791@nixpkgs.nixlore.dev>
In-Reply-To: <188584.patch.d6f0c7e0bc66@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev> <188584.patch.d6f0c7e0bc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584#discussion_r962308791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "FerretDB";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-WSdscZ1/Dix83RE95Iv61rdaSBWx1GMi6qOIPNus+ZI=";
> +  };
> +

```suggestion

  postPatch = ''
    echo ${version} > internal/util/version/gen/version.txt
  '';

```
