From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pict-rs: 0.3.3 -> 0.4.0
Date: Fri, 14 Jul 2023 05:14:53 +0000
Message-ID: <243373.rc1263298160@nixpkgs.nixlore.dev>
In-Reply-To: <243373.patch.497d9b829ad4@nixpkgs.nixlore.dev>
References: <243373@nixpkgs.nixlore.dev> <243373.patch.497d9b829ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243373#discussion_r1263298160
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pict-rs/default.nix b/pkgs/servers/web-apps/pict-rs/default.nix
> @@ -13,21 +13,18 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "mEZBFDR+/aMRFw54Yq+f1gyEz8H+5IggNCpzv3UdDFg=";
> +    sha256 = "sha256-1WNd7Ei21g01S5ko6y+uyhHP+xlGtnrwU8MLMxnW3P8=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;

You can actually delete the cargo.lock again. Yes, importing from it saves some binary cache storage but it comes at the cost of evaluation memory and nixpkgs tarball size.
