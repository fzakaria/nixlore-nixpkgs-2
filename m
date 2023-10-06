From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 34.0.1 -> 34.0.4
Date: Fri, 06 Oct 2023 17:51:17 +0000
Message-ID: <256092.rc1349150426@nixpkgs.nixlore.dev>
In-Reply-To: <256092.patch.48ed94664e9f@nixpkgs.nixlore.dev>
References: <256092@nixpkgs.nixlore.dev> <256092.patch.48ed94664e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256092#discussion_r1349150426
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,33 +9,17 @@ in
> [...]
> -
> -  nativeBuildInputs = [ cmake pkg-config perl go ];
> +  nativeBuildInputs = [ cmake ninja pkg-config perl go ];
>    buildInputs = [ protobuf zlib gtest brotli lz4 zstd libusb1 pcre2 ];
>    propagatedBuildInputs = [ pythonEnv ];
>  
> -  # Don't try to fetch any Go modules via the network:
> -  GOFLAGS = [ "-mod=vendor" ];

Would be nice for the commit to have a note explaining these changes. Looking at the changelog, the removed patches seem to have been upstreamed, but I'm unclear on adding `ninja` or removing `GOFLAGS`.
