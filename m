From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humioctl: init at 0.25.0
Date: Wed, 29 Jul 2020 17:39:00 +0000
Message-ID: <93839.rc462472525@nixpkgs.nixlore.dev>
In-Reply-To: <93839.patch.90b9c8e09854@nixpkgs.nixlore.dev>
References: <93839@nixpkgs.nixlore.dev> <93839.patch.90b9c8e09854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93839#discussion_r462472525
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/logging/humioctl/default.nix b/pkgs/applications/logging/humioctl/default.nix
> @@ -0,0 +1,41 @@
> +{ buildGoModule, fetchFromGitHub, installShellFiles, stdenv }:
> +
> +let
> +  version = "0.25.0";
> +  sha256 = "1x8354m410nf9g167v0i1c77s5w2by7smdlyjwl89ixgdjw04ay3";
> +in buildGoModule {

Please inline these, there's no point to define these as local variables. You'll have to use `rec` in order to define and use the version in the same derivation FYI.
