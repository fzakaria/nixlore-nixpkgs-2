From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qvge: init at 0.6.1
Date: Fri, 13 Nov 2020 19:16:59 +0000
Message-ID: <103647.rc523171460@nixpkgs.nixlore.dev>
In-Reply-To: <103647.rc522536946@nixpkgs.nixlore.dev>
References: <103647@nixpkgs.nixlore.dev> <103647.rc522536946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103647#discussion_r523171460
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qvge/default.nix b/pkgs/applications/graphics/qvge/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ArsMasiuk";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0j4ih03nl6iihhnxrfldkarg9hvxb62lpr58xspn417d3gj6xjll";
> +  };
> +
> +  sourceRoot = "${src.name}/src";

There are a few reasons:

1. It won't be required to update the `sourceRoot` when you override `src`
2. Relying on `src.name` will not work if we switch to fetching tarball, it won't work for filesystem paths either
