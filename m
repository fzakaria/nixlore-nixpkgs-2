From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 25 Oct 2022 11:35:36 +0000
Message-ID: <197613.rc1004373916@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1003810384@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1003810384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1004373916
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  #   https://github.com/coder/coder/blob/075e891f287b27cdb481a48e129f20a1e6a7de12/scripts/build_go.sh#L89
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/coder/coder/buildinfo.tag=${version}"
> +  ];
> +
> +  preBuild = ''

The project uses go embedd to embedd the build JS files into their binary
