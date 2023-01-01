From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 19:31:58 +0000
Message-ID: <208483.rc1059787869@nixpkgs.nixlore.dev>
In-Reply-To: <208483.rc1059693792@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.rc1059693792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059787869
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/ivory-header.nix b/pkgs/misc/urbit/ivory-header.nix
> @@ -0,0 +1,25 @@
> +{ urbit-src, lib, stdenvNoCC, fetchGitHubLFS, curl, xxd }:
> +
> +let
> +  lfs = fetchGitHubLFS {
> +    src = /.
> +      + builtins.unsafeDiscardStringContext "${urbit-src}/bin/ivory.pill";

Because `fetchGitHubLFS` check for a path and i can not concat path + string if string is in `/nix/store`
