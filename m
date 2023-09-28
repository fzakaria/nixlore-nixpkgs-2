From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 10:26:20 +0000
Message-ID: <256884.rc1339891983@nixpkgs.nixlore.dev>
In-Reply-To: <256884.rc1339517921@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.rc1339517921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1339891983
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "just-buildsystem";
> +    repo = "justbuild";
> +    rev = "v${version}";
> +    sha256 = "sha256-5Fz/ID7xKbt6pq2B5/MOS6f2xUnKGvmNAYuPboPwKJY=";
> +  };
> +
> +  bazelapi = fetchurl {

Because here the packed tarball is needed as the distfile for the build and fetchFromGitHub always unpacks the download as far as I know. In this way it is also easier to update this later, because the same format is used to describe the dependency at upstream.
