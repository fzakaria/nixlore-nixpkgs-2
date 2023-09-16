From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscurl: init at unstable-2023-07-10
Date: Sat, 16 Sep 2023 18:56:23 +0000
Message-ID: <243718.rc1327997439@nixpkgs.nixlore.dev>
In-Reply-To: <243718.patch.f02e363265f5@nixpkgs.nixlore.dev>
References: <243718@nixpkgs.nixlore.dev> <243718.patch.f02e363265f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243718#discussion_r1327997439
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/awscurl/default.nix b/pkgs/tools/networking/awscurl/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit (awscurl) pname version meta;
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  # Wrap awscurl so that Python is not in path.

I dont understand this reasoning. Why is it bad, that python is in the path? This wrapper makes overriding the package harder.
