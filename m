From: "sebastinez" <sebastinez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Thu, 20 Jul 2023 12:20:14 +0000
Message-ID: <244417.rc1269381163@nixpkgs.nixlore.dev>
In-Reply-To: <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1269381163
X-GitHub-Login: sebastinez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    libusb1
> +  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      AppKit
>    ];
>  
> -  postInstall = ''
> -    for f in $(find . -name '*.adoc'); do

Maybe we can revert this change since we have now again .adoc files.
Thanks to this commit

https://github.com/radicle-dev/heartwood/commit/af28a0ca07c2a0601e39b14fe3054ecb3f9a3bbc
