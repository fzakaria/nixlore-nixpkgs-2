From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Wed, 14 Jun 2023 21:48:33 +0000
Message-ID: <226734.rc1230204896@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1225360647@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1225360647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1230204896
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -1,59 +1,107 @@
> [...]
> +    rev = "v2.4.1";
> +    sha256 = "sha256-BYL7wxsYRI45l8C3VwxYIIocn5TzJnBtU0UZ9pHwwZw=";
> +  };
> +
> +  eigen = fetchFromGitLab {
> +    owner = "libeigen";
> +    repo = "eigen";
> +    # This commit is not part of master or any release!

This was with gcc 12.2.0. Looking at [ `deps.txt` for 1.15](https://github.com/microsoft/onnxruntime/blob/v1.15.0/cmake/deps.txt) shows that those changes didn't make the cut for the latest release. I think having the out-of-tree version of Eigen is good for now and can be revisited after the next release. Thanks anyhow!
