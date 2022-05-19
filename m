From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rt-tests: init at 2.3
Date: Thu, 19 May 2022 11:22:00 +0000
Message-ID: <172330.rc876934890@nixpkgs.nixlore.dev>
In-Reply-To: <172330.patch.cd309d3d845f@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev> <172330.patch.cd309d3d845f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330#discussion_r876934890
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rt-tests/default.nix b/pkgs/os-specific/linux/rt-tests/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://git.kernel.org/pub/scm/utils/rt-tests/rt-tests.git/snapshot/${pname}-${version}.tar.gz";
> +    sha256 = "Q+rNdpRdsmW2gcsrfwg12EzpvO6qlEP/Mb/OWQMNmr8=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ numactl python3 ];
> +
> +  makeFlags = [ "prefix=$(out)" "DESTDIR=" "PYLIB=$(out)/${pkgs.python3.sitePackages}" ];

```suggestion
  makeFlags = [ "prefix=$(out)" "DESTDIR=" "PYLIB=$(out)/${python3.sitePackages}" ];
```
