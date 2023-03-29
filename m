From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Wed, 29 Mar 2023 10:32:50 +0000
Message-ID: <223572.rc1151730237@nixpkgs.nixlore.dev>
In-Reply-To: <223572.rc1151577897@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev> <223572.rc1151577897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#discussion_r1151730237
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

I can confirm, that the v0.18 version does not compile. Unfortunately, the v0.18 version is very old and no new release is available. https://github.com/zeux/meshoptimizer/compare/v0.18...49d9222 . Maybe we should set the `version` attribute to `"unstable-2023-03-22"` then, because that is the day of the 49d9222 commit.
