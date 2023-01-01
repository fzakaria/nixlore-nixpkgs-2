From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:08:03 +0000
Message-ID: <208483.rc1059693534@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/fetch-github-lfs.nix b/pkgs/misc/urbit/fetch-github-lfs.nix
> @@ -0,0 +1,107 @@
> [...]
> +  #
> +  # If the first 7 characters are unrecognised we assume the path is a binary
> +  # file and set both `oid` and `size` to `null`.
> +  #
> +  # The `oid` and `size` are then JSON decoded into an expression to use
> +  # as the fixed-output derivation's `sha256 = oid`, and to form a download
> +  # operation payload to request the actual lfs blob's real url.
> +  pointer = builtins.fromJSON (builtins.readFile

Please use lib.importJSON
