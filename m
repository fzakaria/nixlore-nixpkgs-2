From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Sat, 04 Feb 2023 10:54:24 +0000
Message-ID: <214384.rc1096518015@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1096113488@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1096113488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096518015
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
> @@ -54,6 +60,10 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  mesonFlags = [

Could we get that documented in a more official place? I've never seen this.

IMO configure flags should go before inputs because I like to put attrs roughly in the order they're used. In my view, flags are used first to pass onto the configure tool (nativeBuildInputs) which in-turn then uses buildInputs in the buildPhase.

I'd love to adhere to a convention/standard here but only if it's decided by a larger sample of the community and documented properly.
