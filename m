From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 2.0.7 -> 2.0.8
Date: Wed, 28 Oct 2020 10:20:52 +0000
Message-ID: <99949.rc513329518@nixpkgs.nixlore.dev>
In-Reply-To: <99949.rc501421335@nixpkgs.nixlore.dev>
References: <99949@nixpkgs.nixlore.dev> <99949.rc501421335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99949#discussion_r513329518
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
> @@ -1,40 +1,33 @@
> [...]
> -    -ldflags=
> -      -X ${t}.Version=${version}
> -      -X ${t}.CommitHash=${src.rev}
> -  '';
> +  vendorSha256 = "19iqvl63g9y6gkzfmv87rrgj4c4y6ngh467ss94rzrhaybj2b2d8";
>  
> -  goDeps = ./deps.nix;
> +  buildFlagsArray = [ "-ldflags=-s -w -X github.com/zyedidia/micro/v2/internal/util.Version=${version} -X github.com/zyedidia/micro/v2/internal/util.CommitHash=${src.rev}" ];

Sorry for the late response. Golang uses `-ldflags` to [set variable values at compile time](https://blog.cloudflare.com/setting-go-variables-at-compile-time/), we use it to set the correct version string, and the [`-s -w` helps to reduce the binary size](https://blog.filippo.io/shrink-your-go-binaries-with-this-one-weird-trick/).
These flags are not required per-se, but if we don't include them, calling `micro --version` doesn't show the correct version.
