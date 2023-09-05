From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbs: init at 1.0.0
Date: Tue, 05 Sep 2023 12:33:24 +0000
Message-ID: <253403.rc1315830507@nixpkgs.nixlore.dev>
In-Reply-To: <253403.patch.8bc7bc50cb96@nixpkgs.nixlore.dev>
References: <253403@nixpkgs.nixlore.dev> <253403.patch.8bc7bc50cb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253403#discussion_r1315830507
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sbs/default.nix b/pkgs/tools/X11/sbs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sbs";
> +  version = "1.0.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/onur-ozkan/${pname}/archive/refs/tags/v${version}.tar.gz";
> +    sha256 = "sha256-Zgu9W/3LwHF/fyaPlxmV/2LdxilO1tU0JY/esLnJVGY=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "onur-ozkan";
    repo = "sbs";
    rev = "${version}"
    sha256 = "sha256-Zgu9W/3LwHF/fyaPlxmV/2LdxilO1tU0JY/esLnJVGY=";
  };
```
`fetchFromGitHub` is better here. It has some Github related optimizations. The hash will probably also change.
