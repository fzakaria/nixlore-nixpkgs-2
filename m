From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humioctl: init at 0.25.0
Date: Wed, 29 Jul 2020 21:02:40 +0000
Message-ID: <93839.rc462586896@nixpkgs.nixlore.dev>
In-Reply-To: <93839.rc462472525@nixpkgs.nixlore.dev>
References: <93839@nixpkgs.nixlore.dev> <93839.rc462472525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93839#discussion_r462586896
X-GitHub-Login: lucperkins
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

I like having these at the top so that it's immediately clear which variables need to be updated for each release. Furthermore, I've come to see `rec` as an [anti-pattern](https://nix.dev/anti-patterns/language.html#rec-expression) to be avoided when possible. I have, however, made the other suggested changes.
