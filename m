From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 18:01:48 +0000
Message-ID: <173484.rc908792112@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908792112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix b/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +let
> +  version = "5.5";
> +in clangStdenv.mkDerivation {
> +  pname = "swift-corelibs-libdispatch";
> +  inherit version;
> +
> +  outputs = [ "dev" "out" "man" ];

`out` should be listed first, otherwise `nix-build -A swift-corelibs-libdispatch` will symlink the dev output into the PWD.
