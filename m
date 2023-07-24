From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Mon, 24 Jul 2023 16:33:55 +0000
Message-ID: <243638.rc1272499681@nixpkgs.nixlore.dev>
In-Reply-To: <243638.rc1265402416@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev> <243638.rc1265402416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#discussion_r1272499681
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cilium";
> +    repo = "pwru";
> +    rev = "v${version}";
> +    hash = "sha256-9UMuHDPDL8nPdL6U+BHHSXvd0iDUigVOa5Tel7n5L4Q=";
> +  };
> +
> +  libpcap = stdenv.mkDerivation {

Because of the static build it seems that if libpcap is not compiled that way, when the build of  Go modules occurs in static mode it fails to find libnl.
