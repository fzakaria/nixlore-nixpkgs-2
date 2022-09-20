From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Tue, 20 Sep 2022 09:30:28 +0000
Message-ID: <191718.rc975112138@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r975112138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -26,26 +32,28 @@ rec {
> [...]
> +  extract =
> +    { name ? "${args.pname}-${args.version}"
> +    , src
> +    , ...
> +    } @ args:
> +    runCommandNoCC "${name}-extracted"
> +      {
> +        buildInputs = [ appimage-exec ];

This should probably be nativeBuildInputs
