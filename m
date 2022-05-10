From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rt-tests: init at 2.3
Date: Tue, 10 May 2022 18:46:09 +0000
Message-ID: <172330.rc869576394@nixpkgs.nixlore.dev>
In-Reply-To: <172330.patch.cd309d3d845f@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev> <172330.patch.cd309d3d845f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330#discussion_r869576394
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rt-tests/default.nix b/pkgs/os-specific/linux/rt-tests/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "2.3";
> +
> +  src = fetchurl {
> +    url = "https://git.kernel.org/pub/scm/utils/rt-tests/rt-tests.git/snapshot/${pname}-${version}.tar.gz";
> +    sha256 = "Q+rNdpRdsmW2gcsrfwg12EzpvO6qlEP/Mb/OWQMNmr8=";
> +  };
> +
> +  buildInputs = with pkgs;[ numactl python3 makeWrapper];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ numactl python3 ];
```
