From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Wed, 02 Aug 2023 16:36:50 +0000
Message-ID: <246506.rc1282166977@nixpkgs.nixlore.dev>
In-Reply-To: <246506.patch.b699b7132350@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev> <246506.patch.b699b7132350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#discussion_r1282166977
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "nhost";
> +  version = "1.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "nhost";
> +    repo = "cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-mjhNZwbYc5RKxDBMmXCllKhHNJYwau5rQABUjKYIkf0=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
