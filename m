From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Wed, 29 Mar 2023 08:31:59 +0000
Message-ID: <223572.rc1151577897@nixpkgs.nixlore.dev>
In-Reply-To: <223572.r1362524341@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev> <223572.r1362524341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#discussion_r1151577897
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gltfpack/default.nix b/pkgs/applications/graphics/gltfpack/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "gltfpack";
> +  version = "0.18";
> +  src = fetchFromGitHub {
> +    owner = "zeux";
> +    repo  = "meshoptimizer";
> +    hash  = "sha256-OWeptdnKFvTyfkz0sFCpiTI7323GfVE8vb8bNUBnslA=";
> +    rev   = "49d9222";

Please use `rev = "refs/tags/v${version}"` instead. This makes updating easier.  Same for the other package.
